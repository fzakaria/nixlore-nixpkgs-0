From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bkyml: drop
Date: Tue, 16 Jun 2026 15:24:04 +0000
Message-ID: <532352.patch.f7d1edf68ecb@nixpkgs.nixlore.dev>
In-Reply-To: <532352@nixpkgs.nixlore.dev>
References: <532352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532352/commits/f7d1edf68ecb911b85719d15547fdab08641df52
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bk/bkyml/package.nix | 49 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/bk/bkyml/package.nix

diff --git a/pkgs/by-name/bk/bkyml/package.nix b/pkgs/by-name/bk/bkyml/package.nix
deleted file mode 100644
index 7a0c32d596d9..000000000000
--- a/pkgs/by-name/bk/bkyml/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "bkyml";
-  version = "1.4.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    sha256 = "01kpx35572mp4xl2fjyvfk39jfgfjcyzymbifk76891kaqkjb7r9";
-  };
-
-  # The pyscaffold is not a runtime dependency but just a python project bootstrapping tool. Thus,
-  # instead of implement this package in nix we remove a dependency on it and fix up the version
-  # of the package, that has been affected by the pyscaffold package dependency removal.
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "['pyscaffold>=3.0a0,<3.1a0'] + " "" \
-      --replace-fail "use_pyscaffold=True"  ""
-    substituteInPlace src/bkyml/__init__.py \
-      --replace-fail "from pkg_resources" "# from pkg_resources" \
-      --replace-fail "get_distribution(dist_name).version" '"${finalAttrs.version}"'
-  '';
-
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
-
-  dependencies = with python3.pkgs; [
-    ruamel-yaml
-  ];
-
-  # Don't run tests because they are broken when run within
-  # buildPythonApplication for reasons I don't quite understand.
-  doCheck = false;
-
-  pythonImportsCheck = [ "bkyml" ];
-
-  meta = {
-    homepage = "https://github.com/joscha/bkyml";
-    description = "CLI tool to generate a pipeline.yaml file for Buildkite on the fly";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6f5df2d5e35a..07b029198ae5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -397,6 +397,7 @@ mapAliases {
   bitwarden_rs-postgresql = throw "'bitwarden_rs-postgresql' has been renamed to/replaced by 'vaultwarden-postgresql'"; # Converted to throw 2025-10-27
   bitwarden_rs-sqlite = throw "'bitwarden_rs-sqlite' has been renamed to/replaced by 'vaultwarden-sqlite'"; # Converted to throw 2025-10-27
   bitwarden_rs-vault = throw "'bitwarden_rs-vault' has been renamed to/replaced by 'vaultwarden-vault'"; # Converted to throw 2025-10-27
+  bkyml = throw "''bkyml' has been removed due to a lack of upstream maintainance"; # Added 2026-06-16
   blackbox = throw "'blackbox' has been removed since it has been deprecated and archived upstream. Consider using pass instead"; # Added 2026-01-16
   blas-reference = throw "blas-reference has been removed since it has been discontinued as free-standing package. It is now contained within lapack-reference."; # Added 2025-10-21
   blender-hip = throw "blender-hip has been removed in favor of setting `config.rocmSupport = true` or using `pkgsRocm.blender`"; # Added 2026-01-04
