From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] email: fix version, modernize
Date: Wed, 29 Jul 2026 23:51:19 +0000
Message-ID: <547249.patch.40a7b8f561d6@nixpkgs.nixlore.dev>
In-Reply-To: <547249@nixpkgs.nixlore.dev>
References: <547249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547249/commits/40a7b8f561d6e51ced5bdd80b4b4860ee4b6a933
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/email/package.nix | 39 ++++++++++---------------------
 1 file changed, 12 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/em/email/package.nix b/pkgs/by-name/em/email/package.nix
index 4ab0524bc94b..1a92570a16b6 100644
--- a/pkgs/by-name/em/email/package.nix
+++ b/pkgs/by-name/em/email/package.nix
@@ -6,37 +6,28 @@
   openssl,
 }:
 
-let
-  eMailSrc = fetchFromGitHub {
-    owner = "deanproxy";
-    repo = "eMail";
-    rev = "7d23c8f508a52bd8809e2af4290417829b6bb5ae";
-    sha256 = "1cxxzhm36civ6vjdgrk7mfmlzkih44kdii6l2xgy4r434s8rzcpn";
-  };
+stdenv.mkDerivation {
+  pname = "email";
+  version = "0-unstable-2016-08-08";
 
-  srcRoot = eMailSrc.name;
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  dlibSrc = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "deanproxy";
-    repo = "dlib";
-    rev = "f62f29e918748b7cea476220f7492672be81c9de";
-    sha256 = "0h34cikch98sb7nsqjnb9wl384c8ndln3m6yb1172l4y89qjg9rr";
+    repo = "eMail";
+    rev = "7d23c8f508a52bd8809e2af4290417829b6bb5ae";
+    fetchSubmodules = true;
+    hash = "sha256-bSTfyRhSWNw4/M3xgX590q34LpiX5rftB3uXkEWgJr0=";
   };
 
-in
-
-stdenv.mkDerivation {
-  pname = "email-git";
-  version = "unstable-2016-01-31";
-  src = eMailSrc;
-
   patches = [
-    # Pul patch pending upstream inclusion for -fno-common toolchain support:
+    # Pull patch pending upstream inclusion for -fno-common toolchain support:
     #   https://github.com/deanproxy/eMail/pull/61
     (fetchpatch {
       name = "fno-common.patch";
       url = "https://github.com/deanproxy/eMail/commit/c3c1e52132832be0e51daa6e0037d5bb79a17751.patch";
-      sha256 = "17ndrb65g0v4y521333h4244419s8nncm0yx2jwv12sf0dl6gy8i";
+      hash = "sha256-EflnaANOi7C5FN2DyqxFOgVCiCBwjBFE8WSDV8zKzZ4=";
     })
   ];
 
@@ -46,12 +37,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ openssl ];
 
-  unpackPhase = ''
-    unpackPhase;
-    cp -Rp ${dlibSrc}/* ${srcRoot}/dlib;
-    chmod -R +w ${srcRoot}/dlib;
-  '';
-
   meta = {
     description = "Command line SMTP client";
     license = lib.licenses.gpl2Plus;
