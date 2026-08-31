From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handlr: fix version, modernize
Date: Mon, 31 Aug 2026 21:01:13 +0000
Message-ID: <558546.patch.ee05dddf4fad@nixpkgs.nixlore.dev>
In-Reply-To: <558546@nixpkgs.nixlore.dev>
References: <558546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558546/commits/ee05dddf4fad29e0fcbaf21df01d711d8d2d601d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handlr/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/handlr/package.nix b/pkgs/by-name/ha/handlr/package.nix
index fc90a8276a86..2c4cd6dba005 100644
--- a/pkgs/by-name/ha/handlr/package.nix
+++ b/pkgs/by-name/ha/handlr/package.nix
@@ -6,17 +6,20 @@
   shared-mime-info,
   libiconv,
   installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage {
   pname = "handlr";
-  version = "unstable-2021-08-29";
+  version = "0.6.4-unstable-2021-08-28";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "chmln";
     repo = "handlr";
     rev = "90e78ba92d0355cb523abf268858f3123fd81238";
-    sha256 = "sha256-wENhlUBwfNg/r7yMKa1cQI1fbFw+qowwK8EdO912Yys=";
+    hash = "sha256-wENhlUBwfNg/r7yMKa1cQI1fbFw+qowwK8EdO912Yys=";
   };
 
   cargoHash = "sha256-/Kk2vuFkgtHarLrjqc5PkRZL2pV1Y7Gb02mWwtaVpDI=";
@@ -27,9 +30,7 @@ rustPlatform.buildRustPackage {
   ];
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  preCheck = ''
-    export HOME=$TEMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = ''
     installShellCompletion \
