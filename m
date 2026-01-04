From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.netapp-ontap: relax deps
Date: Sun, 04 Jan 2026 01:35:27 +0000
Message-ID: <476758.patch.c16411853a9e@nixpkgs.nixlore.dev>
In-Reply-To: <476758@nixpkgs.nixlore.dev>
References: <476758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476758/commits/c16411853a9e65405cacbff3ccb4f4690881bfbe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netapp-ontap/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/netapp-ontap/default.nix b/pkgs/development/python-modules/netapp-ontap/default.nix
index b6ea2846f813..fe1a8dd9f7b6 100644
--- a/pkgs/development/python-modules/netapp-ontap/default.nix
+++ b/pkgs/development/python-modules/netapp-ontap/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-bzDGsKCEH3oszuz4OKnOg7WTMQTnJAGh7POmGhRCyzc=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'marshmallow>=3.21.3,<4.0.0' 'marshmallow>=3.21.3'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
