From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_jujutsu:_0.29.0_=E2=86=92_0.33.0?=
Date: Wed, 01 Oct 2025 12:14:25 +0000
Message-ID: <447715.patch.037575b3aef8@nixpkgs.nixlore.dev>
In-Reply-To: <447715@nixpkgs.nixlore.dev>
References: <447715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447715/commits/037575b3aef8b4ba4623c0e7a189978b46d899f4
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5ce6bbea8592084f873914d46cb3a5dacec2374)

Manually resolved conflicts, as some updates were squashed:

f5ce6bbea8592084f873914d46cb3a5dacec2374 (0.32 → 0.33)
f7be70b4b5b1332146f090c969067e16ab7d10a6 (0.31 → 0.32)
398b16e16cc688d8ffcf820d1ec50a55da44a108 (treewide)
5b5a582132c053f0105bac93a21d649c4bb73cfc (0.30 → 0.31)
a395e1ac6dd1ce7f7ea3636d9d11057a168ead5c
e32c48547d3bf184d858bd1391b979705160e629 (0.29 → 0.30)
---
 pkgs/by-name/ju/jujutsu/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 2fcd4254906f..15305a9b944a 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -18,16 +18,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jujutsu";
-  version = "0.29.0";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "jj-vcs";
     repo = "jj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jyhjKppwK+emwLEXtOJKU0f4mPdLzDrQabnHhpyUzmw=";
+    hash = "sha256-EKYM18UavIbZeI5/F5OKUzyjQip0yb6WPt6BZ2YpYww=";
   };
 
-  cargoHash = "sha256-1bb7YWXExS62s83rprHa0byUBJUCdw6JDYkQ3VZcje8=";
+  cargoHash = "sha256-iIMmtuf4uDe2PX/X3UW8sDt3kPTij8Nlh/SU92abvUw=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -62,12 +62,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "jj-cli"
   ];
 
-  # taplo-cli (used in tests) always creates a reqwest client, which
-  # requires configd access on macOS.
-  sandboxProfile = ''
-    (allow mach-lookup (global-name "com.apple.SystemConfiguration.configd"))
-  '';
-
   env = {
     # Disable vendored libraries.
     ZSTD_SYS_USE_PKG_CONFIG = "1";
