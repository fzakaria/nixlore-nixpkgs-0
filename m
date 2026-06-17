From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.python3-nmap: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:12 +0000
Message-ID: <532778.patch.2538c000a624@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/2538c000a624873209a93bec4e3c14ab71c92b3e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python3-nmap/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python3-nmap/default.nix b/pkgs/development/python-modules/python3-nmap/default.nix
index c41f20fc6acf..d4728a58a3b7 100644
--- a/pkgs/development/python-modules/python3-nmap/default.nix
+++ b/pkgs/development/python-modules/python3-nmap/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-d/rH3aRNh9SDyVvbiTFCQyfZ6amtnH2iSwKqTOlVLNY=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="1.9.1"' 'version="${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ simplejson ];
