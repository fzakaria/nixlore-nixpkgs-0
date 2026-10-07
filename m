From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.sqlite-migrate: relax uv-build
Date: Wed, 07 Oct 2026 18:13:32 +0000
Message-ID: <571450.patch.0d794ce1791f@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/0d794ce1791fc0e2a59f4d8b5cb57d8ebde5b022
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlite-migrate/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqlite-migrate/default.nix b/pkgs/development/python-modules/sqlite-migrate/default.nix
index bf6f670e1d75..fd55f13f6a44 100644
--- a/pkgs/development/python-modules/sqlite-migrate/default.nix
+++ b/pkgs/development/python-modules/sqlite-migrate/default.nix
@@ -21,12 +21,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-0fU3yOujqc4mZS4XcsM9xH2iK9fFX5MUsmuc/o+I+nY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.18,<0.12.0" "uv_build"
+  '';
+
   build-system = [
     setuptools
     uv-build
   ];
 
-  propagatedBuildInputs = [ sqlite-utils ];
+  dependencies = [ sqlite-utils ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
