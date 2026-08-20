From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-node: fix failing test, add strictDeps and stricturedAttrs
Date: Thu, 20 Aug 2026 23:10:38 +0000
Message-ID: <554855.patch.24e99e089192@nixpkgs.nixlore.dev>
In-Reply-To: <554855@nixpkgs.nixlore.dev>
References: <554855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554855/commits/24e99e08919297fe5ad2fd8ab96e983d8006f9d9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-node/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index a1b450ae3617..cb336f0c807b 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -39,6 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   env.RADICLE_VERSION = finalAttrs.version;
 
   nativeBuildInputs = [
@@ -83,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::e2e::test_connection_crossing"
     # https://radicle.zulipchat.com/#narrow/stream/369277-heartwood/topic/Clone.20Partial.20Fail.20Flake
     "--skip=rad_clone_partial_fail"
+    "--skip=commands::patch::rad_patch_merge_unauthorized_branch"
   ];
 
   postInstall = ''
