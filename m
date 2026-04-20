From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywinbox: unbreak on darwin
Date: Mon, 20 Apr 2026 12:37:25 +0000
Message-ID: <511728.patch.1d3104f77bd1@nixpkgs.nixlore.dev>
In-Reply-To: <511728@nixpkgs.nixlore.dev>
References: <511728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511728/commits/1d3104f77bd1e14ee4fbdf7aea7676288f2f9bea
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywinbox/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pywinbox/default.nix b/pkgs/development/python-modules/pywinbox/default.nix
index 9815316daf3a..63d18a832aa7 100644
--- a/pkgs/development/python-modules/pywinbox/default.nix
+++ b/pkgs/development/python-modules/pywinbox/default.nix
@@ -36,6 +36,12 @@ buildPythonPackage (finalAttrs: {
     pyobjc-framework-Cocoa
   ];
 
+  # It's called pyobjc-core instead of pyobjc in nixpkgs.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace setup.py \
+      --replace-fail 'pyobjc' 'pyobjc-core'
+  '';
+
   # requires x session (use ewmhlib)
   pythonImportsCheck = [ ];
   doCheck = false;
