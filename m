From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gitolite: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:41:42 +0000
Message-ID: <600708.patch.ce485a3eacdc@nixpkgs.nixlore.dev>
In-Reply-To: <600708@nixpkgs.nixlore.dev>
References: <600708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600708/commits/ce485a3eacdcc893f7a2e981d9f3aace7888db65
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitolite/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitolite/package.nix b/pkgs/by-name/gi/gitolite/package.nix
index 7a1d7ad20d55..a006873fb9d3 100644
--- a/pkgs/by-name/gi/gitolite/package.nix
+++ b/pkgs/by-name/gi/gitolite/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  bashNonInteractive,
   coreutils,
   fetchFromCodeberg,
   git,
@@ -21,11 +22,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TgpSP7s1iFbI2F9bZ0fEwYvl+qXggC9NjDUXejV+uJ0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of the shell commands, triggers and VREFs
     net-tools
     perl
   ];
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    perl # ./install
+  ];
   propagatedBuildInputs = [ git ];
 
   dontBuild = true;
