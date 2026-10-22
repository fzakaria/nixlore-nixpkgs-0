From: "Jan Heidbrink" <jan.heidbrink@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-histdb: 0-unstable-2024-04-18 -> 0-unstable-2026-09-18
Date: Thu, 22 Oct 2026 07:02:50 +0000
Message-ID: <577209.patch.03b2cf5cdef6@nixpkgs.nixlore.dev>
In-Reply-To: <577209@nixpkgs.nixlore.dev>
References: <577209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577209/commits/03b2cf5cdef6a5c72e27078b7064502423c7ebbe
X-GitHub-Login: jheidbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the new fzf integration histdb-fzf.zsh

Assisted by Pi Coding Agent + GLM 5.3
---
 pkgs/by-name/zs/zsh-histdb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-histdb/package.nix b/pkgs/by-name/zs/zsh-histdb/package.nix
index 5ad1773e2323..6c67d95d255a 100644
--- a/pkgs/by-name/zs/zsh-histdb/package.nix
+++ b/pkgs/by-name/zs/zsh-histdb/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "zsh-histdb";
-  version = "0-unstable-2024-04-18";
+  version = "0-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "larkery";
     repo = "zsh-histdb";
-    rev = "90a6c104d0fcc0410d665e148fa7da28c49684eb";
-    hash = "sha256-vtG1poaRVbfb/wKPChk1WpPgDq+7udLqLfYfLqap4Vg=";
+    rev = "27b719a993414321135ddaf73f9a4ecf785bd8c5";
+    hash = "sha256-w1HsIkhsB6iG6yFBpiNcyXPiuPprkoQ49wO1jfWRExs=";
   };
 
   postPatch = ''
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
 
     install -Dt $out/share/zsh-histdb/ \
-      sqlite-history.zsh histdb-interactive.zsh histdb-{merge,migrate}
+      sqlite-history.zsh histdb-fzf.zsh histdb-interactive.zsh histdb-{merge,migrate}
 
     runHook postInstall
   '';
