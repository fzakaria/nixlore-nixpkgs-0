From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.sqlite-migrate: relax uv-build
Date: Tue, 18 Aug 2026 19:12:47 +0000
Message-ID: <554025.patch.2257d6ade25f@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/2257d6ade25f6c24f66623c9413d8eb554b86746
X-GitHub-Login: dotlambda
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
 
