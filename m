From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-cli: add missing `aws-lc` depend
Date: Sat, 17 Oct 2026 20:57:07 +0000
Message-ID: <575398.patch.5a4ad89d65ca@nixpkgs.nixlore.dev>
In-Reply-To: <575398@nixpkgs.nixlore.dev>
References: <575398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575398/commits/5a4ad89d65cab015fcc2f22eec4dbd4713150adc
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails in `staging` as:

> AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
---
 pkgs/by-name/fo/forgejo-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index 4216ecd5fbdc..b19346a413d3 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   installShellFiles,
   writableTmpDirAsHomeHook,
+  aws-lc,
   libgit2,
   oniguruma,
   openssl,
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     libgit2
     oniguruma
     openssl
