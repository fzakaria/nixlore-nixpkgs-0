From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pymoo: allow cma version as specified in pyproject.toml
Date: Tue, 16 Dec 2025 23:58:18 +0000
Message-ID: <471495.patch.bfbe92b491e5@nixpkgs.nixlore.dev>
In-Reply-To: <471495@nixpkgs.nixlore.dev>
References: <471495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471495/commits/bfbe92b491e5d7fc17686ce4eb102a3c617cf221
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer need to relax the cma dependency pymoo fixed its dependency
spec.
---
 pkgs/development/python-modules/pymoo/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
index 87d5c6ba0fd1..b49d92bd2119 100644
--- a/pkgs/development/python-modules/pymoo/default.nix
+++ b/pkgs/development/python-modules/pymoo/default.nix
@@ -63,7 +63,6 @@ buildPythonPackage rec {
         "file://${pymoo_data}/"
   '';
 
-  pythonRelaxDeps = [ "cma" ];
   pythonRemoveDeps = [ "alive-progress" ];
 
   build-system = [
