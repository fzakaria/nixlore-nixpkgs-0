From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh-unwrapped: use system `sqlite` lib
Date: Wed, 07 Oct 2026 08:47:24 +0000
Message-ID: <571219.patch.4f3ae63fe18a@nixpkgs.nixlore.dev>
In-Reply-To: <571219@nixpkgs.nixlore.dev>
References: <571219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571219/commits/4f3ae63fe18a4103d33c578362b48b68eadf16ee
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 1554b07fd583..66759bae21ce 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -3,6 +3,7 @@
   lib,
   rustPlatform,
   installShellFiles,
+  sqlite,
   fetchFromGitHub,
   nix-update-script,
   buildPackages,
@@ -33,6 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
+  buildInputs = [ sqlite ];
+
   # pkgs.sudo is not available on the Darwin platform, and thus breaks build
   # if added to nativeCheckInputs. We must manually disable the tests that
   # *require* it, because they will fail when sudo is missing.
@@ -105,7 +108,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  env.NH_REV = finalAttrs.src.tag;
+  env = {
+    NH_REV = finalAttrs.src.tag;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
+  };
 
   meta = {
     changelog = "https://github.com/nix-community/nh/blob/${finalAttrs.src.tag}/CHANGELOG.md";
