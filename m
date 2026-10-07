From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-chain: un-vendor libz, enable __structuredAttrs
Date: Wed, 07 Oct 2026 23:56:21 +0000
Message-ID: <571546.patch.386abe03802b@nixpkgs.nixlore.dev>
In-Reply-To: <571546@nixpkgs.nixlore.dev>
References: <571546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571546/commits/386abe03802b86e5ab4aed537741e4a2832f5007
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-chain/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 41faff0a2aa4..b89bcedf0330 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  libz,
   openssl,
   git,
   nix-update-script,
@@ -13,6 +14,8 @@ rustPlatform.buildRustPackage {
   pname = "git-chain";
   version = "0-unstable-2025-03-25";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "dashed";
     repo = "git-chain";
@@ -22,9 +25,16 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-0Ur80eIKQIsM5vyIt+9YpFufHTk97+T+KXoAkJE90Ag=";
 
+  env = {
+    LIBZ_SYS_STATIC = 0;
+  };
+
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libz
+    openssl
+  ];
 
   nativeCheckInputs = [ git ];
 
