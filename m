From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuxmv: fix homepage and rename from nuXmv
Date: Sun, 08 Feb 2026 21:03:13 +0000
Message-ID: <488471.patch.adfadd13f878@nixpkgs.nixlore.dev>
In-Reply-To: <488471@nixpkgs.nixlore.dev>
References: <488471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488471/commits/adfadd13f8786bb69b95543f59d88e90faf85594
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/nu/nuXmv/package.nix | 47 -------------------------------
 pkgs/by-name/nu/nuxmv/package.nix | 47 +++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix        |  1 +
 3 files changed, 48 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nuXmv/package.nix
 create mode 100644 pkgs/by-name/nu/nuxmv/package.nix

diff --git a/pkgs/by-name/nu/nuXmv/package.nix b/pkgs/by-name/nu/nuXmv/package.nix
deleted file mode 100644
index 51164773a4d4..000000000000
--- a/pkgs/by-name/nu/nuXmv/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gmp,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nuXmv";
-  version = "2.0.0";
-
-  src = fetchurl {
-    url = "https://es-static.fbk.eu/tools/nuxmv/downloads/nuXmv-${version}-${
-      if stdenv.hostPlatform.isDarwin then "macosx64" else "linux64"
-    }.tar.gz";
-    sha256 =
-      if stdenv.hostPlatform.isDarwin then
-        "sha256-48I+FhJUUam1nMCMMM47CwGO82BYsNz0eHDHXBfqO2E="
-      else
-        "sha256-Gf+QgAjTrysZj7qTtt1wcQPganDtO0YtRY4ykhLPzVo=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gmp ];
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 -t $out/bin ./bin/nuXmv
-    runHook postInstall
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    wrapProgram $out/bin/nuXmv --prefix DYLD_LIBRARY_PATH : ${gmp}/lib
-  '';
-
-  meta = {
-    description = "Symbolic model checker for analysis of finite and infinite state systems";
-    homepage = "https://nuxmv.fbk.eu/pmwiki.php";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ siraben ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-    ];
-  };
-}
diff --git a/pkgs/by-name/nu/nuxmv/package.nix b/pkgs/by-name/nu/nuxmv/package.nix
new file mode 100644
index 000000000000..ae61e27a36ee
--- /dev/null
+++ b/pkgs/by-name/nu/nuxmv/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gmp,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nuxmv";
+  version = "2.0.0";
+
+  src = fetchurl {
+    url = "https://es-static.fbk.eu/tools/nuxmv/downloads/nuXmv-${version}-${
+      if stdenv.hostPlatform.isDarwin then "macosx64" else "linux64"
+    }.tar.gz";
+    sha256 =
+      if stdenv.hostPlatform.isDarwin then
+        "sha256-48I+FhJUUam1nMCMMM47CwGO82BYsNz0eHDHXBfqO2E="
+      else
+        "sha256-Gf+QgAjTrysZj7qTtt1wcQPganDtO0YtRY4ykhLPzVo=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gmp ];
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 -t $out/bin ./bin/nuXmv
+    runHook postInstall
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapProgram $out/bin/nuXmv --prefix DYLD_LIBRARY_PATH : ${gmp}/lib
+  '';
+
+  meta = {
+    description = "Symbolic model checker for analysis of finite and infinite state systems";
+    homepage = "https://nuxmv.fbk.eu/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ siraben ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..7dcdc7f7b3b6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1382,6 +1382,7 @@ mapAliases {
   NSPlist = throw "'NSPlist' has been renamed to/replaced by 'nsplist'"; # Converted to throw 2025-10-27
   nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
   nushellFull = throw "'nushellFull' has been renamed to/replaced by 'nushell'"; # Converted to throw 2025-10-27
+  nuXmv = warnAlias "'nuXmv' has been renamed to 'nuxmv'" nuxmv; # Added 2026-02-08
   o = throw "'o' has been renamed to/replaced by 'orbiton'"; # Converted to throw 2025-10-27
   oam-tools = throw "'oam-tools' has been become part of amass"; # Added 2025-12-21
   oathToolkit = throw "'oathToolkit' has been renamed to/replaced by 'oath-toolkit'"; # Converted to throw 2025-10-27
