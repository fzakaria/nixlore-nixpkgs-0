From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.celery-batches: unpin celery
Date: Sat, 06 Dec 2025 17:51:58 +0000
Message-ID: <468482.patch.47aa718bb713@nixpkgs.nixlore.dev>
In-Reply-To: <468482@nixpkgs.nixlore.dev>
References: <468482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468482/commits/47aa718bb71377b80c11e7bebd73b80048c02e36
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery-batches/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
index 7a6893fc0749..e129dcf10248 100644
--- a/pkgs/development/python-modules/celery-batches/default.nix
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    # https://github.com/clokep/celery-batches/pull/100
+    "celery"
+  ];
+
   dependencies = [ celery ];
 
   # requires a running celery
