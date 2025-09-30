From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] treewide: undo changes causing rebuilds
Date: Tue, 30 Sep 2025 16:24:16 +0000
Message-ID: <447520.patch.c4e05431d7f8@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/c4e05431d7f82ff939493f5c0db32a08100a1786
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 6f1c69680ce7..e6e50149c385 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     export ac_cv_func_realloc_0_nonnull=yes
   '';
 
-  configureFlags =
+  ${if stdenv.hostPlatform.isCygwin then "configureFlags" else null} =
     # from flex.cygport
     lib.optional stdenv.hostPlatform.isCygwin "--disable-shared";
 
