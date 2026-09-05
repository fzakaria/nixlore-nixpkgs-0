From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geocoder: patch version
Date: Sat, 05 Sep 2026 08:20:39 +0000
Message-ID: <560135.patch.800c08c6c898@nixpkgs.nixlore.dev>
In-Reply-To: <560135@nixpkgs.nixlore.dev>
References: <560135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560135/commits/800c08c6c898a0c32c19ca2dc5a1870dee1c4372
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geocoder/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/geocoder/default.nix b/pkgs/development/python-modules/geocoder/default.nix
index ab5b8a2b2be0..c1f382cc5fe0 100644
--- a/pkgs/development/python-modules/geocoder/default.nix
+++ b/pkgs/development/python-modules/geocoder/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version=version," "version='${finalAttrs.version}',"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
