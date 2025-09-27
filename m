From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mhcflurry: fix for python 3.13
Date: Sat, 27 Sep 2025 21:12:39 +0000
Message-ID: <446771.patch.62c60b6ed92b@nixpkgs.nixlore.dev>
In-Reply-To: <446771@nixpkgs.nixlore.dev>
References: <446771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446771/commits/62c60b6ed92b6573cb87a138e57e6c749657735d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mhcflurry/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 611b67645165..88b99c0da802 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,6 +31,14 @@ buildPythonPackage rec {
     hash = "sha256-TNb3oKZvgBuXoSwsTuEJjFKEVZyHynazuPInj7wVKs8=";
   };
 
+  # pipes has been removed in python 3.13
+  postPatch = ''
+    substituteInPlace mhcflurry/downloads.py \
+      --replace-fail \
+        "from pipes import quote" \
+        "from shlex import quote"
+  '';
+
   # keras and tensorflow are not in the official setup.py requirements but are required for the CLI utilities to run.
   dependencies = [
     appdirs
