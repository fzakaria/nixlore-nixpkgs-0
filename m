From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stac-validator: fix pyproject name
Date: Thu, 30 Jul 2026 08:16:20 +0000
Message-ID: <547349.patch.63d365c462a0@nixpkgs.nixlore.dev>
In-Reply-To: <547349@nixpkgs.nixlore.dev>
References: <547349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547349/commits/63d365c462a00f3a4b0da2fe31ac61ad2720dadf
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also update Nix pname to `stac_valid` to match pyproject name,
but `stac_validator` looks more appropriate/correct.
---
 pkgs/development/python-modules/stac-validator/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/stac-validator/default.nix b/pkgs/development/python-modules/stac-validator/default.nix
index 9ee95a50b442..eba80f3c601c 100644
--- a/pkgs/development/python-modules/stac-validator/default.nix
+++ b/pkgs/development/python-modules/stac-validator/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-JrLpny4PDXvjKN1iQ0uxcTuPgNTykZzv7RdQDoMLQT4=";
   };
 
+  postPatch = ''
+    substituteInPlace ./pyproject.toml \
+      --replace-fail  'name = "stac_valid"' 'name = "stac_validator"'
+  '';
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
