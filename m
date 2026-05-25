From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cynthion: relax pygreat dependency
Date: Mon, 25 May 2026 06:28:05 +0000
Message-ID: <523899.patch.e04b73aa6a7a@nixpkgs.nixlore.dev>
In-Reply-To: <523899@nixpkgs.nixlore.dev>
References: <523899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523899/commits/e04b73aa6a7a2e8c634ee2b2a3bb6d75c651d001
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pins pygreat~=2024.0.5, but cynthion 0.2.4 works fine against
pygreat 2026.0.0; drop the constraint so the package builds against
the current pygreat.
---
 pkgs/development/python-modules/cynthion/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
index ebaaea6079cf..a99fa93099bd 100644
--- a/pkgs/development/python-modules/cynthion/default.nix
+++ b/pkgs/development/python-modules/cynthion/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [ "pygreat" ];
+
   pythonRemoveDeps = [ "future" ];
 
   dependencies = [
