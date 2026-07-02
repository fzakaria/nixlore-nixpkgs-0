From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pyhanko-cli: use pyprojectVersionPatchHook
Date: Thu, 02 Jul 2026 17:38:23 +0000
Message-ID: <537886.patch.a949442ca2ac@nixpkgs.nixlore.dev>
In-Reply-To: <537886@nixpkgs.nixlore.dev>
References: <537886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537886/commits/a949442ca2ac5b498780a96dd458e92372e41a09
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyhanko-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyhanko-cli/package.nix b/pkgs/by-name/py/pyhanko-cli/package.nix
index ea5188efdcdf..e3f2c8c3ba06 100644
--- a/pkgs/by-name/py/pyhanko-cli/package.nix
+++ b/pkgs/by-name/py/pyhanko-cli/package.nix
@@ -23,10 +23,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     substituteInPlace src/pyhanko/cli/version.py \
       --replace-fail "0.0.0.dev1" "${finalAttrs.version}" \
       --replace-fail "(0, 0, 0, 'dev1')" "tuple(\"${finalAttrs.version}\".split(\".\"))"
-    substituteInPlace pyproject.toml \
-      --replace-fail "0.0.0.dev1" "${finalAttrs.version}"
   '';
 
+  nativeBuildInputs = [
+    python3Packages.pyprojectVersionPatchHook
+  ];
+
   build-system = [ python3Packages.setuptools ];
 
   dependencies =
