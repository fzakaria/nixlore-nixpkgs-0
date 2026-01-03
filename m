From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uutils-diffutils: fix `meta.changelog`
Date: Sat, 03 Jan 2026 13:57:51 +0000
Message-ID: <476602.patch.d799792ca533@nixpkgs.nixlore.dev>
In-Reply-To: <476602@nixpkgs.nixlore.dev>
References: <476602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476602/commits/d799792ca5336a6cfb8fb81de54169502ec633dd
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-diffutils/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
index f5dbfa5d0270..5935d7a9ce95 100644
--- a/pkgs/by-name/uu/uutils-diffutils/package.nix
+++ b/pkgs/by-name/uu/uutils-diffutils/package.nix
@@ -25,12 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=ed_diff::tests::test_permutations_empty_lines"
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/uutils/diffutils/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/uutils/diffutils/releases/tag/v${finalAttrs.version}";
     description = "Drop-in replacement of diffutils in Rust";
     homepage = "https://github.com/uutils/diffutils";
     license = lib.licenses.mit;
