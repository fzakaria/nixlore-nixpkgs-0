From: "Aiden Schembri" <aiden.schembri.23@um.edu.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmotor: 0.6.1 -> 0.6.2
Date: Wed, 08 Jul 2026 09:00:40 +0000
Message-ID: <539519.patch.eae90b243f97@nixpkgs.nixlore.dev>
In-Reply-To: <539519@nixpkgs.nixlore.dev>
References: <539519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539519/commits/eae90b243f97efd238318675c6569bf4ca9ada2e
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmotor/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmotor/package.nix b/pkgs/by-name/op/openmotor/package.nix
index e06ef932f2c1..1b29e1c4918f 100644
--- a/pkgs/by-name/op/openmotor/package.nix
+++ b/pkgs/by-name/op/openmotor/package.nix
@@ -11,16 +11,20 @@
   nix-update-script,
 }:
 
+let
+  # openMotor does not use QtPdf, which pulls in QtWebEngine.
+  pyqt6 = python3Packages.pyqt6.override { withPdf = false; };
+in
 python3Packages.buildPythonApplication rec {
   pname = "openmotor";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reilleya";
     repo = "openMotor";
     tag = "v${version}";
-    hash = "sha256-5b/Q/qjd2EH+OG6pAZhPTnEnFy0e/reBH8sIH0DZORo=";
+    hash = "sha256-DPEC0nW2z7kuOAZE6ZWk1Ge+cx2V9XdwjWMDOcKPLdY=";
   };
 
   patches = [
