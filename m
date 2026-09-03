From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boa: fix darwin build
Date: Thu, 03 Sep 2026 01:43:29 +0000
Message-ID: <559352.patch.d3cf5b0ce4d3@nixpkgs.nixlore.dev>
In-Reply-To: <559352@nixpkgs.nixlore.dev>
References: <559352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559352/commits/d3cf5b0ce4d3bb56a98d3fc2bae852204d1afbb2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boa/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boa/package.nix b/pkgs/by-name/bo/boa/package.nix
index 8f6f45c2e1eb..dff64371d7af 100644
--- a/pkgs/by-name/bo/boa/package.nix
+++ b/pkgs/by-name/bo/boa/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  cmake,
   pkg-config,
   bzip2,
   openssl,
@@ -30,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "boa_cli"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cmake ];
 
   buildInputs = [
     bzip2
