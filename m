From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-instafix: fix build by using system oniguruma
Date: Tue, 05 May 2026 09:15:09 +0000
Message-ID: <516795.patch.4d5085ec84d2@nixpkgs.nixlore.dev>
In-Reply-To: <516795@nixpkgs.nixlore.dev>
References: <516795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516795/commits/4d5085ec84d2a38143088b7b96463ad4c8b19378
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-instafix/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-instafix/package.nix b/pkgs/by-name/gi/git-instafix/package.nix
index 3df04ce4e9a3..410e349fa4fa 100644
--- a/pkgs/by-name/gi/git-instafix/package.nix
+++ b/pkgs/by-name/gi/git-instafix/package.nix
@@ -2,6 +2,8 @@
   gitMinimal,
   lib,
   libgit2,
+  oniguruma,
+  pkg-config,
   rustPlatform,
   stdenv,
   fetchFromGitHub,
@@ -19,9 +21,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-B0XTk0KxA60AuaS6eO3zF/eA/cTcLwA31ipG4VjvO8Q=";
 
-  buildInputs = [ libgit2 ];
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libgit2
+    oniguruma
+  ];
+
   nativeCheckInputs = [ gitMinimal ];
 
+  env.RUSTONIG_SYSTEM_LIBONIG = true;
+
   meta = {
     description = "Quickly fix up an old commit using your currently-staged changes";
     mainProgram = "git-instafix";
