From: "BetaPoisoner" <sdhds954@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 21:42:51 +0000
Message-ID: <495618.patch.b088f496315d@nixpkgs.nixlore.dev>
In-Reply-To: <495618@nixpkgs.nixlore.dev>
References: <495618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495618/commits/b088f496315dd982b1a7fca0a71dc255f6cc04bd
X-GitHub-Login: enderfare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../editors/chronicler/default.nix            | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 74 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/chronicler/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bffac97c82f6..bbc2927d00d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7880,6 +7880,12 @@
     githubId = 36283171;
     name = "Daniel";
   };
+  enderfare = {
+    name = "ender.fare";
+    email = "ender.fare.md@gmail.com";
+    github = "enderfare";
+    githubId = 135335132;
+  };
   endgame = {
     email = "jack@jackkelly.name";
     github = "endgame";
diff --git a/pkgs/applications/editors/chronicler/default.nix b/pkgs/applications/editors/chronicler/default.nix
new file mode 100644
index 000000000000..e5bd634483e6
--- /dev/null
+++ b/pkgs/applications/editors/chronicler/default.nix
@@ -0,0 +1,65 @@
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+, autoPatchelfHook
+, makeWrapper
+, gtk3
+, webkitgtk_4_1   # matches the .deb dependency libwebkit2gtk-4.1-0
+, wrapGAppsHook3   # ensures GTK environment variables are set
+}:
+
+stdenv.mkDerivation rec {
+  pname = "chronicler";
+  version = "0.47.0";
+
+  src = fetchurl {
+    url = "https://github.com/mak-kirkland/chronicler/releases/download/v${version}-alpha/Chronicler_${version}_amd64.deb";
+hash = "sha256:f8711d8b2a0f685aef1d2f6b9dd4d43134873764114b5fdb54530d7dc4c3ff82";
+  };
+
+  nativeBuildInputs = [ dpkg autoPatchelfHook makeWrapper wrapGAppsHook3 ];
+
+  buildInputs = [
+    gtk3
+    webkitgtk_4_1
+  ];
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg -x $src $out
+
+    # Move files from usr/ to the root of $out
+    cp -r $out/usr/* $out/
+    rm -rf $out/usr
+
+    # Some .deb packages also install to /opt; handle that if present
+    if [ -d $out/opt ]; then
+      cp -r $out/opt/* $out/
+      rm -rf $out/opt
+    fi
+
+    # Ensure binaries are executable
+    find $out/bin $out/lib -type f -exec chmod +x {} \; 2>/dev/null || true
+
+    runHook postInstall
+  '';
+
+  # autoPatchelfHook and wrapGAppsHook automatically fix binaries and set up GTK.
+
+  meta = with lib; {
+    description = "A worldbuilding application";
+    longDescription = ''
+      Chronicler is an application for worldbuilding, allowing you to create
+      and manage complex fictional worlds.
+    '';
+    homepage = "https://chronicler.pro/";
+    license = licenses.free;        # free software, exact license unknown
+    maintainers = [ "beta | ender" ];   # as requested
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6ef0add7e5f..ba89f90a7977 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -322,7 +322,9 @@ with pkgs;
   chef-cli = callPackage ../tools/misc/chef-cli { };
 
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
-
+  
+  chronicler = callPackage ../applications/editors/chronicler { };
+  
   cup-docker-noserver = cup-docker.override { withServer = false; };
 
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
