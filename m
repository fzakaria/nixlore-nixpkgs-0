From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.eventlet: relax greenlet
Date: Wed, 17 Sep 2025 11:39:51 +0000
Message-ID: <443710.patch.038a1f1a57d9@nixpkgs.nixlore.dev>
In-Reply-To: <443710@nixpkgs.nixlore.dev>
References: <443710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443710/commits/038a1f1a57d97f9ca0799423c78a9cabce642c52
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greenlet is built into pypy but the version number is older.
Since the tests do not run, we cannot be super sure that this works 100%
but some following packages built. Maybe we should bring back greenlet
to pypy as a package but that is a bigger task for another PR.
---
 pkgs/development/python-modules/eventlet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
index f1077552559a..2a652cfe73f6 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
     hash = "sha256-fzCN+idYQ97nuDVfYn6VYQFBaaMxmnjWzFrmn+Aj+u4=";
   };
 
+  pythonRelaxDeps = lib.optionals isPyPy [ "greenlet" ];
+
   nativeBuildInputs = [
     hatch-vcs
     hatchling
