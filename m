From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucky-commit: fix Darwin aarch64 cargo deps patch path
Date: Tue, 28 Apr 2026 04:58:12 +0000
Message-ID: <514314.patch.ab5718dacfcf@nixpkgs.nixlore.dev>
In-Reply-To: <514314@nixpkgs.nixlore.dev>
References: <514314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514314/commits/ab5718dacfcf85fb1911a6f7a1396486c7db5ccb
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucky-commit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lucky-commit/package.nix b/pkgs/by-name/lu/lucky-commit/package.nix
index ab5adb72164d..e18b7ed7de1e 100644
--- a/pkgs/by-name/lu/lucky-commit/package.nix
+++ b/pkgs/by-name/lu/lucky-commit/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # LLVM Apple assembler rejects `:lo12:` combined with `@PAGEOFF`.
   postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-    substituteInPlace "$cargoDepsCopy"/sha1-asm-*/src/aarch64_apple.S \
+    substituteInPlace "$cargoDepsCopy"/*/sha1-asm-*/src/aarch64_apple.S \
       --replace-fail "#:lo12:.K0@PAGEOFF" ".K0@PAGEOFF" \
       --replace-fail "#:lo12:.K1@PAGEOFF" ".K1@PAGEOFF" \
       --replace-fail "#:lo12:.K2@PAGEOFF" ".K2@PAGEOFF" \
