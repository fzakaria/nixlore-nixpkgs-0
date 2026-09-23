From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bluezero: patch version
Date: Wed, 23 Sep 2026 08:35:06 +0000
Message-ID: <566114.patch.9dd8e0ffa72f@nixpkgs.nixlore.dev>
In-Reply-To: <566114@nixpkgs.nixlore.dev>
References: <566114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566114/commits/9dd8e0ffa72f896116de70f31ef9f7a8dd94b91c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bluezero/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/bluezero/default.nix b/pkgs/development/python-modules/bluezero/default.nix
index b301c40b3a7c..a14ee9c1789c 100644
--- a/pkgs/development/python-modules/bluezero/default.nix
+++ b/pkgs/development/python-modules/bluezero/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-H5760bPdA7NECiOWI7fLCxW3K7+c2L0Y3sa/E/krJJw=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='0.9.0'," "version='${finalAttrs.version}',"
+  '';
+
   build-system = [
     setuptools
   ];
