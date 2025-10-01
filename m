From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] python3Packages.systembridgemodels: fix version metadata
Date: Wed, 01 Oct 2025 12:33:11 +0000
Message-ID: <447720.patch.80b542af8766@nixpkgs.nixlore.dev>
In-Reply-To: <447720@nixpkgs.nixlore.dev>
References: <447720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447720/commits/80b542af8766e5841cc3a1ac72f36d889e3cb973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/systembridgemodels/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/systembridgemodels/default.nix b/pkgs/development/python-modules/systembridgemodels/default.nix
index 4ee187884243..151fcd1f3cf0 100644
--- a/pkgs/development/python-modules/systembridgemodels/default.nix
+++ b/pkgs/development/python-modules/systembridgemodels/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-Yh16la+3zk+igdMyHov4rf2M1yAT3JYYe/0IYu/SmVY=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail ".dev0" ""
+  '';
+
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "systembridgemodels" ];
