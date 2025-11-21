From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.sphinx-jinja2-compat: patchPhase -> postPatch
Date: Fri, 21 Nov 2025 18:06:04 +0000
Message-ID: <463822.patch.0e088a2780fb@nixpkgs.nixlore.dev>
In-Reply-To: <463822@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822/commits/0e088a2780fbb8f2c5d7a311afee7807ee99a32a
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sphinx-jinja2-compat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix b/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix
index 35a2fa063a94..11f8c0b6b587 100644
--- a/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix
+++ b/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-AYjwgC1Cw9pymXUztVoAgVZZp40/gdS0dHsfsVpXKOY=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace \
       requirements.txt PKG-INFO pyproject.toml \
       --replace-fail "standard-imghdr==3.10.14" "standard-imghdr"
