From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.openhomedevice: fix version
Date: Sun, 26 Jul 2026 09:56:25 +0000
Message-ID: <545894.patch.e1a1d0fcc851@nixpkgs.nixlore.dev>
In-Reply-To: <545894@nixpkgs.nixlore.dev>
References: <545894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545894/commits/e1a1d0fcc8512a1eb47b239ec3eeb0fcde4fe688
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openhomedevice/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index cd7cd11f7843..31bd4afecc13 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-u05aciRFCnqMJRClUMApAPDLpXOKn4wUTLgvR7BVZTA=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version = '2.2.1'," "version = '${version}',"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
