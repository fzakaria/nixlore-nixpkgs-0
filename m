From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mymcplus: use gitUpdater for updateScript
Date: Wed, 02 Dec 2026 08:00:23 +0000
Message-ID: <596472.patch.bcba70cc02a2@nixpkgs.nixlore.dev>
In-Reply-To: <596472@nixpkgs.nixlore.dev>
References: <596472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596472/commits/bcba70cc02a271221d1d1ee3a211602e9112f00c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/my/mymcplus/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/my/mymcplus/package.nix b/pkgs/by-name/my/mymcplus/package.nix
index 3ac0470f92c7..d6191034beb4 100644
--- a/pkgs/by-name/my/mymcplus/package.nix
+++ b/pkgs/by-name/my/mymcplus/package.nix
@@ -3,6 +3,7 @@
   fetchFromSourcehut,
   python3Packages,
   wrapGAppsHook3,
+  gitUpdater,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -30,6 +31,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "mymcplus" ];
 
+  # nix-update mistakes the commits of upstream's lightweight tags for versions
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = {
     homepage = "https://git.sr.ht/~thestr4ng3r/mymcplus";
     description = "PlayStation 2 memory card manager";
