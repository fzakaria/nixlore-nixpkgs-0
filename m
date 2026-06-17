From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.pyexcel-io: fix version in setup.py
Date: Wed, 17 Jun 2026 20:51:52 +0000
Message-ID: <532778.patch.ab4ae03bc7d1@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/ab4ae03bc7d1be53123e58e85ca2c61d732bd0a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexcel-io/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyexcel-io/default.nix b/pkgs/development/python-modules/pyexcel-io/default.nix
index 8ec7dad0213c..5e4137eb0060 100644
--- a/pkgs/development/python-modules/pyexcel-io/default.nix
+++ b/pkgs/development/python-modules/pyexcel-io/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-DBiHHiKXR26/WPJDmEZpRgjvJitFaidbV41Tvn0etLY=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'VERSION = "0.6.7"' 'VERSION = "${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ lml ];
