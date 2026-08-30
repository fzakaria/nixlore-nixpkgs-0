From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndi: replace/rename from ndi-6
Date: Sun, 30 Aug 2026 15:23:57 +0000
Message-ID: <558084.patch.299cfaedab70@nixpkgs.nixlore.dev>
In-Reply-To: <558084@nixpkgs.nixlore.dev>
References: <558084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558084/commits/299cfaedab7078932d643a88e426ebcb04a0f2da
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndi-6/package.nix  | 89 ------------------------------
 pkgs/by-name/nd/ndi-6/update.py    | 77 --------------------------
 pkgs/by-name/nd/ndi-6/version.json |  1 -
 pkgs/by-name/nd/ndi/package.nix    | 28 +++++-----
 pkgs/by-name/nd/ndi/update.py      |  4 +-
 pkgs/by-name/nd/ndi/version.json   |  2 +-
 pkgs/top-level/aliases.nix         |  1 +
 7 files changed, 19 insertions(+), 183 deletions(-)
 delete mode 100644 pkgs/by-name/nd/ndi-6/package.nix
 delete mode 100755 pkgs/by-name/nd/ndi-6/update.py
 delete mode 100644 pkgs/by-name/nd/ndi-6/version.json

diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
deleted file mode 100644
index 5541a7f23421..000000000000
--- a/pkgs/by-name/nd/ndi-6/package.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  avahi,
-  ffmpeg_7,
-  obs-studio-plugins,
-}:
-
-let
-  versionJSON = lib.importJSON ./version.json;
-  ndiPlatform =
-    if stdenv.hostPlatform.isAarch64 then
-      "aarch64-rpi4-linux-gnueabi"
-    else if stdenv.hostPlatform.isAarch32 then
-      "arm-rpi2-linux-gnueabihf"
-    else if stdenv.hostPlatform.isx86_64 then
-      "x86_64-linux-gnu"
-    else
-      throw "unsupported platform for NDI SDK";
-in
-stdenv.mkDerivation rec {
-  pname = "ndi-6";
-  version = versionJSON.version;
-  majorVersion = lib.versions.major version;
-  installerName = "Install_NDI_SDK_v${majorVersion}_Linux";
-
-  src = fetchurl {
-    url = "https://downloads.ndi.tv/SDK/NDI_SDK_Linux/${installerName}.tar.gz";
-    hash = versionJSON.hash;
-  };
-
-  unpackPhase = ''
-    unpackFile $src
-    echo y | ./${installerName}.sh
-    sourceRoot="NDI SDK for Linux";
-  '';
-
-  installPhase = ''
-    mkdir -p $out $out/share/doc/ndi-6
-    mv bin/${ndiPlatform} $out/bin
-    mv lib/${ndiPlatform} $out/lib
-    # Fake ndi version 5 for compatibility with DistroAV (obs plugin using NDI)
-    ln -s $out/lib/libndi.so $out/bin/libndi.so.5
-    mv include examples $out/
-    mv licenses $out/share/doc/ndi-6/licenses
-    mv documentation/* $out/share/doc/ndi-6/
-  '';
-
-  dontPatchELF = true;
-
-  fixupPhase = ''
-    for i in $out/bin/*; do
-      if [ -L "$i" ]; then continue; fi
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i"
-      patchelf --set-rpath "${avahi}/lib:${ffmpeg_7.lib}/lib:${stdenv.cc.libc}/lib" "$i"
-    done
-    for i in $out/lib/*; do
-      if [ -L "$i" ]; then continue; fi
-      patchelf --set-rpath "${avahi}/lib:${ffmpeg_7.lib}/lib:${stdenv.cc.libc}/lib" "$i"
-    done
-  '';
-
-  # Stripping breaks ndi-record.
-  dontStrip = true;
-
-  passthru.tests = {
-    inherit (obs-studio-plugins) distroav;
-  };
-
-  passthru.updateScript = ./update.py;
-
-  meta = {
-    homepage = "https://ndi.video/ndi-sdk/";
-    description = "NDI Software Developer Kit";
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-      "aarch64-linux"
-      "armv7l-linux"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      globule655
-      ChaosAttractor
-    ];
-  };
-}
diff --git a/pkgs/by-name/nd/ndi-6/update.py b/pkgs/by-name/nd/ndi-6/update.py
deleted file mode 100755
index 1f828dab2275..000000000000
--- a/pkgs/by-name/nd/ndi-6/update.py
+++ /dev/null
@@ -1,77 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.absl-py ps.requests ])"
-
-import hashlib
-import io
-import json
-import os.path
-import tarfile
-
-import requests
-from absl import app, flags
-
-BASE_NAME = "Install_NDI_SDK_v6_Linux"
-NDI_SDK_URL = f"https://downloads.ndi.tv/SDK/NDI_SDK_Linux/{BASE_NAME}.tar.gz"
-NDI_EXEC = f"{BASE_NAME}.sh"
-
-NDI_ARCHIVE_MAGIC = b"__NDI_ARCHIVE_BEGIN__\n"
-
-FLAG_out = flags.DEFINE_string("out", None, "Path to read/write version.json from/to.")
-
-
-def find_version_json() -> str:
-    if FLAG_out.value:
-        return FLAG_out.value
-    try_paths = ["pkgs/by-name/nd/ndi-6/version.json", "version.json"]
-    for path in try_paths:
-        if os.path.exists(path):
-            return path
-    raise Exception(
-        "Couldn't figure out where to write version.json; try specifying --out"
-    )
-
-
-def fetch_tarball() -> bytes:
-    r = requests.get(NDI_SDK_URL)
-    r.raise_for_status()
-    return r.content
-
-
-def read_version(tarball: bytes) -> str:
-    # Find the inner script.
-    outer_tarfile = tarfile.open(fileobj=io.BytesIO(tarball), mode="r:gz")
-    eula_script = outer_tarfile.extractfile(NDI_EXEC).read()
-
-    # Now find the archive embedded within the script.
-    archive_start = eula_script.find(NDI_ARCHIVE_MAGIC) + len(NDI_ARCHIVE_MAGIC)
-    inner_tarfile = tarfile.open(
-        fileobj=io.BytesIO(eula_script[archive_start:]), mode="r:gz"
-    )
-
-    # Now find Version.txt...
-    version_txt = (
-        inner_tarfile.extractfile("NDI SDK for Linux/Version.txt")
-        .read()
-        .decode("utf-8")
-    )
-    _, _, version = version_txt.strip().partition(" v")
-    return version
-
-
-def main(argv):
-    tarball = fetch_tarball()
-
-    sha256 = hashlib.sha256(tarball).hexdigest()
-    version = {
-        "hash": f"sha256:{sha256}",
-        "version": read_version(tarball),
-    }
-
-    out_path = find_version_json()
-    with open(out_path, "w") as f:
-        json.dump(version, f)
-        f.write("\n")
-
-
-if __name__ == "__main__":
-    app.run(main)
diff --git a/pkgs/by-name/nd/ndi-6/version.json b/pkgs/by-name/nd/ndi-6/version.json
deleted file mode 100644
index 202489ca8ffe..000000000000
--- a/pkgs/by-name/nd/ndi-6/version.json
+++ /dev/null
@@ -1 +0,0 @@
-{"hash": "sha256:f0314f245446defc488b63ceb4689acf1a965aeefdadacb70571bb216a8cc183", "version": "6.3.2.0"}
diff --git a/pkgs/by-name/nd/ndi/package.nix b/pkgs/by-name/nd/ndi/package.nix
index 2b2475d4cb6c..5541a7f23421 100644
--- a/pkgs/by-name/nd/ndi/package.nix
+++ b/pkgs/by-name/nd/ndi/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   avahi,
-  ffmpeg_4,
+  ffmpeg_7,
   obs-studio-plugins,
 }:
 
@@ -16,19 +16,16 @@ let
       "arm-rpi2-linux-gnueabihf"
     else if stdenv.hostPlatform.isx86_64 then
       "x86_64-linux-gnu"
-    else if stdenv.hostPlatform.isi686 then
-      "i686-linux-gnu"
     else
       throw "unsupported platform for NDI SDK";
 in
 stdenv.mkDerivation rec {
-  pname = "ndi";
+  pname = "ndi-6";
   version = versionJSON.version;
-  majorVersion = builtins.head (builtins.splitVersion version);
+  majorVersion = lib.versions.major version;
   installerName = "Install_NDI_SDK_v${majorVersion}_Linux";
 
   src = fetchurl {
-    name = "${pname}-${version}.tar.gz";
     url = "https://downloads.ndi.tv/SDK/NDI_SDK_Linux/${installerName}.tar.gz";
     hash = versionJSON.hash;
   };
@@ -40,12 +37,14 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out $out/share/doc/${pname}-${version}
+    mkdir -p $out $out/share/doc/ndi-6
     mv bin/${ndiPlatform} $out/bin
     mv lib/${ndiPlatform} $out/lib
+    # Fake ndi version 5 for compatibility with DistroAV (obs plugin using NDI)
+    ln -s $out/lib/libndi.so $out/bin/libndi.so.5
     mv include examples $out/
-    mv licenses $out/share/doc/${pname}-${version}/licenses
-    mv documentation/* $out/share/doc/${pname}-${version}/
+    mv licenses $out/share/doc/ndi-6/licenses
+    mv documentation/* $out/share/doc/ndi-6/
   '';
 
   dontPatchELF = true;
@@ -54,11 +53,11 @@ stdenv.mkDerivation rec {
     for i in $out/bin/*; do
       if [ -L "$i" ]; then continue; fi
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i"
-      patchelf --set-rpath "${avahi}/lib:${ffmpeg_4.lib}/lib:${stdenv.cc.libc}/lib" "$i"
+      patchelf --set-rpath "${avahi}/lib:${ffmpeg_7.lib}/lib:${stdenv.cc.libc}/lib" "$i"
     done
     for i in $out/lib/*; do
       if [ -L "$i" ]; then continue; fi
-      patchelf --set-rpath "${avahi}/lib:${ffmpeg_4.lib}/lib:${stdenv.cc.libc}/lib" "$i"
+      patchelf --set-rpath "${avahi}/lib:${ffmpeg_7.lib}/lib:${stdenv.cc.libc}/lib" "$i"
     done
   '';
 
@@ -68,6 +67,7 @@ stdenv.mkDerivation rec {
   passthru.tests = {
     inherit (obs-studio-plugins) distroav;
   };
+
   passthru.updateScript = ./update.py;
 
   meta = {
@@ -79,9 +79,11 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
       "armv7l-linux"
     ];
-    maintainers = with lib.maintainers; [ ChaosAttractor ];
-    hydraPlatforms = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      globule655
+      ChaosAttractor
+    ];
   };
 }
diff --git a/pkgs/by-name/nd/ndi/update.py b/pkgs/by-name/nd/ndi/update.py
index e80260210368..df300056fd57 100755
--- a/pkgs/by-name/nd/ndi/update.py
+++ b/pkgs/by-name/nd/ndi/update.py
@@ -10,7 +10,7 @@ import tarfile
 import requests
 from absl import app, flags
 
-BASE_NAME = "Install_NDI_SDK_v5_Linux"
+BASE_NAME = "Install_NDI_SDK_v6_Linux"
 NDI_SDK_URL = f"https://downloads.ndi.tv/SDK/NDI_SDK_Linux/{BASE_NAME}.tar.gz"
 NDI_EXEC = f"{BASE_NAME}.sh"
 
@@ -22,7 +22,7 @@ FLAG_out = flags.DEFINE_string("out", None, "Path to read/write version.json fro
 def find_version_json() -> str:
     if FLAG_out.value:
         return FLAG_out.value
-    try_paths = ["pkgs/development/libraries/ndi/version.json", "version.json"]
+    try_paths = ["pkgs/by-name/nd/ndi/version.json", "version.json"]
     for path in try_paths:
         if os.path.exists(path):
             return path
diff --git a/pkgs/by-name/nd/ndi/version.json b/pkgs/by-name/nd/ndi/version.json
index 1631cd03e8fb..202489ca8ffe 100644
--- a/pkgs/by-name/nd/ndi/version.json
+++ b/pkgs/by-name/nd/ndi/version.json
@@ -1 +1 @@
-{"hash": "sha256:0wh5bqy9xx08wnfah92pgs4f6xn6mwfyhwdzbhf5ghkbw8pc7z0w", "version": "5.6.1"}
+{"hash": "sha256:f0314f245446defc488b63ceb4689acf1a965aeefdadacb70571bb216a8cc183", "version": "6.3.2.0"}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index de92261db1f6..af87e6b6f9b9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1818,6 +1818,7 @@ mapAliases {
   nasc = throw "'nasc' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   nats-streaming-server = throw "'nats-streaming-server' has been removed as critical bug fixes and security fixes will no longer be performed as of June of 2023"; # Added 2025-10-13
   ncdu_2 = throw "'ncdu_2' has been renamed to/replaced by 'ncdu'"; # Converted to throw 2025-10-27
+  ndi-6 = warnAlias "'ndi-6' has been renamed to/replaced by 'ndi'" ndi; # Added 2026-08-31
   ndjbdns = throw "'ndjbdns' has been removed as it has been pulled upstream"; # Added 2025-12-18
   ndstrim = ndstrim-rs; # Added 2026-07-11
   near-cli = throw "'near-cli' has been removed as upstream has deprecated it and archived the source code repo"; # Added 2025-11-10
