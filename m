From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysaml2: mark broken
Date: Thu, 16 Oct 2025 21:43:44 +0000
Message-ID: <452743.patch.ea9c00b162c4@nixpkgs.nixlore.dev>
In-Reply-To: <452743@nixpkgs.nixlore.dev>
References: <452743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452743/commits/ea9c00b162c441f9ab41f004a1ddc82b5c5c2002
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is incompatible with our version of xmlschema.
---
 pkgs/development/python-modules/pysaml2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
index 188bf2e3f80e..53eac4e8caad 100644
--- a/pkgs/development/python-modules/pysaml2/default.nix
+++ b/pkgs/development/python-modules/pysaml2/default.nix
@@ -98,6 +98,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "saml2" ];
 
   meta = with lib; {
+    # https://github.com/IdentityPython/pysaml2/issues/947
+    broken = lib.versionAtLeast xmlschema.version "4.2.0";
     description = "Python implementation of SAML Version 2 Standard";
     homepage = "https://github.com/IdentityPython/pysaml2";
     changelog = "https://github.com/IdentityPython/pysaml2/blob/v${version}/CHANGELOG.md";
