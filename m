From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hg-git: fix build
Date: Sat, 11 Oct 2025 20:58:52 +0000
Message-ID: <451123.patch.f87e573852eb@nixpkgs.nixlore.dev>
In-Reply-To: <451123@nixpkgs.nixlore.dev>
References: <451123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451123/commits/f87e573852eb1652f1f5fb4718d5bae0dbf49ffe
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hg-git/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
index 04e8fe1cc581..e714a9f5ee1b 100644
--- a/pkgs/development/python-modules/hg-git/default.nix
+++ b/pkgs/development/python-modules/hg-git/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
     mercurial
   ];
 
+  pythonRelaxDeps = [ "dulwich" ];
+
   pythonImportsCheck = [ "hggit" ];
 
   meta = with lib; {
