From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fscrypt: drop -experimental suffix and corresponding comment
Date: Thu, 22 Jan 2026 02:40:03 +0000
Message-ID: <482520.patch.2ecafd30f66b@nixpkgs.nixlore.dev>
In-Reply-To: <482520@nixpkgs.nixlore.dev>
References: <482520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482520/commits/2ecafd30f66b430e6c393115bfb9598bafab7c06
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream removed their warning in v0.3.1 (sept. 2021):
https://github.com/google/fscrypt/commit/3f865a76c5891b1664136decb4f2eb6ee5391f57

fixes #221731
---
 nixos/modules/security/pam.nix                |  8 +--
 .../fs/fscrypt-experimental/package.nix       | 62 -------------------
 pkgs/by-name/fs/fscrypt/package.nix           | 59 ++++++++++++++++++
 pkgs/by-name/si/sirikali/package.nix          |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 66 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/fs/fscrypt-experimental/package.nix
 create mode 100644 pkgs/by-name/fs/fscrypt/package.nix

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index c263c04cb0c3..fb3be94e3b1f 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1252,7 +1252,7 @@ let
                       name = "fscrypt";
                       enable = config.security.pam.enableFscrypt;
                       control = "optional";
-                      modulePath = "${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so";
+                      modulePath = "${pkgs.fscrypt}/lib/security/pam_fscrypt.so";
                     }
                     {
                       name = "zfs_key";
@@ -1449,7 +1449,7 @@ let
                 name = "fscrypt";
                 enable = config.security.pam.enableFscrypt;
                 control = "optional";
-                modulePath = "${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so";
+                modulePath = "${pkgs.fscrypt}/lib/security/pam_fscrypt.so";
               }
               {
                 name = "zfs_key";
@@ -1610,7 +1610,7 @@ let
                 name = "fscrypt";
                 enable = config.security.pam.enableFscrypt;
                 control = "optional";
-                modulePath = "${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so";
+                modulePath = "${pkgs.fscrypt}/lib/security/pam_fscrypt.so";
               }
               {
                 name = "zfs_key-skip-systemd";
@@ -2663,7 +2663,7 @@ in
       ++ lib.optionals config.security.pam.enableOTPW [ pkgs.otpw ]
       ++ lib.optionals config.security.pam.oath.enable [ pkgs.oath-toolkit ]
       ++ lib.optionals config.security.pam.p11.enable [ pkgs.pam_p11 ]
-      ++ lib.optionals config.security.pam.enableFscrypt [ pkgs.fscrypt-experimental ]
+      ++ lib.optionals config.security.pam.enableFscrypt [ pkgs.fscrypt ]
       ++ lib.optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ];
 
     security.wrappers = {
diff --git a/pkgs/by-name/fs/fscrypt-experimental/package.nix b/pkgs/by-name/fs/fscrypt-experimental/package.nix
deleted file mode 100644
index 9566b1cf0ec6..000000000000
--- a/pkgs/by-name/fs/fscrypt-experimental/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  gnum4,
-  pam,
-  fscrypt-experimental,
-}:
-
-# Don't use this for anything important yet!
-
-buildGoModule rec {
-  pname = "fscrypt";
-  version = "0.3.7";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "fscrypt";
-    rev = "v${version}";
-    hash = "sha256-3Xz5ro+V2mfSVqiS7RcB4QH3Whv/XaMLCiUc50bAKf0=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace 'TAG_VERSION := $(shell git describe --tags)' "" \
-      --replace "/usr/local" "$out"
-  '';
-
-  vendorHash = "sha256-lR3qcRSVQjxyBuqHv5warfVVJy5zdomfE0DEJbA/RkQ=";
-
-  doCheck = false;
-
-  nativeBuildInputs = [ gnum4 ];
-  buildInputs = [ pam ];
-
-  buildPhase = ''
-    runHook preBuild
-    make
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    make install
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "High-level tool for the management of Linux filesystem encryption";
-    mainProgram = "fscrypt";
-    longDescription = ''
-      This tool manages metadata, key generation, key wrapping, PAM integration,
-      and provides a uniform interface for creating and modifying encrypted
-      directories.
-    '';
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/google/fscrypt/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/fs/fscrypt/package.nix b/pkgs/by-name/fs/fscrypt/package.nix
new file mode 100644
index 000000000000..197b68daf3f7
--- /dev/null
+++ b/pkgs/by-name/fs/fscrypt/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gnum4,
+  pam,
+}:
+
+buildGoModule rec {
+  pname = "fscrypt";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "fscrypt";
+    rev = "v${version}";
+    hash = "sha256-3Xz5ro+V2mfSVqiS7RcB4QH3Whv/XaMLCiUc50bAKf0=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace 'TAG_VERSION := $(shell git describe --tags)' "" \
+      --replace "/usr/local" "$out"
+  '';
+
+  vendorHash = "sha256-lR3qcRSVQjxyBuqHv5warfVVJy5zdomfE0DEJbA/RkQ=";
+
+  doCheck = false;
+
+  nativeBuildInputs = [ gnum4 ];
+  buildInputs = [ pam ];
+
+  buildPhase = ''
+    runHook preBuild
+    make
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    make install
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "High-level tool for the management of Linux filesystem encryption";
+    mainProgram = "fscrypt";
+    longDescription = ''
+      This tool manages metadata, key generation, key wrapping, PAM integration,
+      and provides a uniform interface for creating and modifying encrypted
+      directories.
+    '';
+    inherit (src.meta) homepage;
+    changelog = "https://github.com/google/fscrypt/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/si/sirikali/package.nix b/pkgs/by-name/si/sirikali/package.nix
index a2ebb86b243a..3435d3660f58 100644
--- a/pkgs/by-name/si/sirikali/package.nix
+++ b/pkgs/by-name/si/sirikali/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   qt6,
   kdePackages,
-  fscrypt-experimental,
+  fscrypt,
   gocryptfs,
   sshfs,
   libgcrypt,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   qtWrapperArgs = [
     "--prefix PATH : ${
       lib.makeBinPath [
-        fscrypt-experimental
+        fscrypt
         gocryptfs
         sshfs
       ]
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 90369d595043..5a8cb53e2cd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -924,6 +924,7 @@ mapAliases {
   freerdpUnstable = throw "'freerdpUnstable' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
+  fscrypt-experimental = warnAlias "'fscrypt-experimental' has been renamed to/replaced by 'fscrypt'" fscrypt; # Added 2026-01-19
   fuse-7z-ng = throw "'fuse-7z-ng' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
   fuse-ext2 = throw "'fuse-ext2' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-08-05
   fusee-launcher = throw "'fusee-launcher' was removed as upstream removed the original source repository fearing legal repercussions"; # Added 2025-07-05
