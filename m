From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aerosandbox: fix PyPI wheel fetch
Date: Fri, 20 Nov 2026 12:58:38 +0000
Message-ID: <590847.patch.f46a1c73ba4b@nixpkgs.nixlore.dev>
In-Reply-To: <590847@nixpkgs.nixlore.dev>
References: <590847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590847/commits/f46a1c73ba4b37be1a6b0873a894e012ebdb42cf
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aerosandbox/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aerosandbox/default.nix b/pkgs/development/python-modules/aerosandbox/default.nix
index d01f6fcbf888..652d866777f4 100644
--- a/pkgs/development/python-modules/aerosandbox/default.nix
+++ b/pkgs/development/python-modules/aerosandbox/default.nix
@@ -22,7 +22,8 @@ buildPythonPackage (finalAttrs: {
   format = "wheel";
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
+    pname = "aerosandbox";
+    inherit (finalAttrs) version;
     format = "wheel";
 
     python = "py3";
