From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.sphinxfeed-lsaffre: fix version in sphinxfeed.py
Date: Wed, 17 Jun 2026 20:52:20 +0000
Message-ID: <532778.patch.388a73241ce5@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/388a73241ce513a0f5ae3a81164d65f1e33d7c39
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxfeed-lsaffre/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix b/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
index 1bddcab744a7..0d829173438c 100644
--- a/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
+++ b/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-2hS8EzaUlxAqBT0R5NMYAuj3ZMPq+x5nqJnidQOAGfM=";
   };
 
+  postPatch = ''
+    substituteInPlace sphinxfeed.py \
+      --replace-fail "__version__ = '0.3.5'" "__version__ = '${finalAttrs.version}'"
+  '';
+
   build-system = [
     hatchling
   ];
