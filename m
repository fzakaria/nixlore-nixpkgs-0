From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-tpm-pk11: rename from simpleTpmPk11
Date: Thu, 12 Feb 2026 04:17:48 +0000
Message-ID: <489657.patch.5ab0851d6796@nixpkgs.nixlore.dev>
In-Reply-To: <489657@nixpkgs.nixlore.dev>
References: <489657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489657/commits/5ab0851d67968402913dd55d789a309bea77cee3
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 pkgs/by-name/si/simple-tpm-pk11/package.nix | 45 +++++++++++++++++++++
 pkgs/by-name/si/simpleTpmPk11/package.nix   | 45 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 46 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/si/simple-tpm-pk11/package.nix
 delete mode 100644 pkgs/by-name/si/simpleTpmPk11/package.nix

diff --git a/pkgs/by-name/si/simple-tpm-pk11/package.nix b/pkgs/by-name/si/simple-tpm-pk11/package.nix
new file mode 100644
index 000000000000..8f27b09bac2c
--- /dev/null
+++ b/pkgs/by-name/si/simple-tpm-pk11/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  trousers,
+  openssl,
+  opencryptoki,
+  autoreconfHook,
+  libtool,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "simple-tpm-pk11";
+  version = "0.07";
+
+  src = fetchFromGitHub {
+    owner = "ThomasHabets";
+    repo = "simple-tpm-pk11";
+    rev = finalAttrs.version;
+    sha256 = "sha256-wJ0U4ZNg60+XJTSAMs9gaMTWVePE5dfv5cZWDqwnSlY=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    libtool
+  ];
+  buildInputs = [
+    trousers
+    openssl
+    opencryptoki
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Simple PKCS11 provider for TPM chips";
+    longDescription = ''
+      A simple library for using the TPM chip to secure SSH keys.
+    '';
+    homepage = "https://github.com/ThomasHabets/simple-tpm-pk11";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/si/simpleTpmPk11/package.nix b/pkgs/by-name/si/simpleTpmPk11/package.nix
deleted file mode 100644
index 8f27b09bac2c..000000000000
--- a/pkgs/by-name/si/simpleTpmPk11/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  trousers,
-  openssl,
-  opencryptoki,
-  autoreconfHook,
-  libtool,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "simple-tpm-pk11";
-  version = "0.07";
-
-  src = fetchFromGitHub {
-    owner = "ThomasHabets";
-    repo = "simple-tpm-pk11";
-    rev = finalAttrs.version;
-    sha256 = "sha256-wJ0U4ZNg60+XJTSAMs9gaMTWVePE5dfv5cZWDqwnSlY=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    libtool
-  ];
-  buildInputs = [
-    trousers
-    openssl
-    opencryptoki
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Simple PKCS11 provider for TPM chips";
-    longDescription = ''
-      A simple library for using the TPM chip to secure SSH keys.
-    '';
-    homepage = "https://github.com/ThomasHabets/simple-tpm-pk11";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..86244bb1f228 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1703,6 +1703,7 @@ mapAliases {
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
+  simpleTpmPk11 = warnAlias "'simpleTpmPk11' has been renamed to 'simple-tpm-pk11'" simple-tpm-pk11; # Added 2026-02-12
   sioclient = throw "'sioclient' has been removed as it is no longer used by freedv, and doesn't build with newer asio"; # Added 2025-12-03
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
   sipwitch = throw "'sipwitch' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
