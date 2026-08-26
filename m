From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbonsai: enable strictDeps & __structuredAttrs, use tag for fetcher, adopt
Date: Wed, 26 Aug 2026 22:23:11 +0000
Message-ID: <556844.patch.a1d768735dde@nixpkgs.nixlore.dev>
In-Reply-To: <556844@nixpkgs.nixlore.dev>
References: <556844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556844/commits/a1d768735ddede04d36c711e1d25e08b53ed3471
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbonsai/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cb/cbonsai/package.nix b/pkgs/by-name/cb/cbonsai/package.nix
index 104b3045a3a1..beda36aebd3b 100644
--- a/pkgs/by-name/cb/cbonsai/package.nix
+++ b/pkgs/by-name/cb/cbonsai/package.nix
@@ -11,14 +11,16 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "cbonsai";
   version = "1.4.2";
+  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "jallbrit";
     repo = "cbonsai";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TZb/5DBdWcl54GoZXxz2xYy9dXq5lmJQsOA3C26tjEU=";
   };
 
+  strictDeps = true;
   nativeBuildInputs = [
     pkg-config
     scdoc
@@ -32,9 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Grow bonsai trees in your terminal";
-    mainProgram = "cbonsai";
     homepage = "https://gitlab.com/jallbrit/cbonsai";
     license = lib.licenses.gpl3Only;
+    mainProgram = "cbonsai";
+    maintainers = with lib.maintainers; [ quantenzitrone ];
     platforms = lib.platforms.unix;
   };
 })
