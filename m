From: "Ben C" <ben@bwc9876.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] owmods-cli: use system aws-lc
Date: Sun, 08 Nov 2026 19:24:25 +0000
Message-ID: <585063.patch.432a2b09eba7@nixpkgs.nixlore.dev>
In-Reply-To: <585063@nixpkgs.nixlore.dev>
References: <585063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585063/commits/432a2b09eba7323e497affe09a9d7ea4f56534f4
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owmods-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owmods-cli/package.nix b/pkgs/by-name/ow/owmods-cli/package.nix
index 691d7e5cf129..841aad1f6647 100644
--- a/pkgs/by-name/ow/owmods-cli/package.nix
+++ b/pkgs/by-name/ow/owmods-cli/package.nix
@@ -12,8 +12,8 @@
   mono,
   wrapWithMono ? true,
   openssl,
+  aws-lc,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "owmods-cli";
   version = "0.16.0";
@@ -35,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     zstd
+    aws-lc
     libsoup_3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
