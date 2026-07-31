From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyca: remove
Date: Fri, 31 Jul 2026 08:20:37 +0000
Message-ID: <547677.patch.f67f89715ce3@nixpkgs.nixlore.dev>
In-Reply-To: <547677@nixpkgs.nixlore.dev>
References: <547677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547677/commits/f67f89715ce3f13bc895c6b3eff51525becde46d
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyca/package.nix | 92 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 92 deletions(-)
 delete mode 100644 pkgs/by-name/py/pyca/package.nix

diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
deleted file mode 100644
index 82dc9b8d2372..000000000000
--- a/pkgs/by-name/py/pyca/package.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  python3,
-  buildNpmPackage,
-  fetchFromGitHub,
-  jq,
-  stdenv,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      # pyca is incompatible with SQLAlchemy 2.0
-      sqlalchemy = super.sqlalchemy_1_4;
-    };
-  };
-
-  frontend = buildNpmPackage rec {
-    pname = "pyca";
-    version = "4.5";
-
-    src = fetchFromGitHub {
-      owner = "opencast";
-      repo = "pyCA";
-      rev = "v${version}";
-      sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
-    };
-
-    npmDepsHash = "sha256-0U+semrNWTkNu3uQQkiJKZT1hB0/IfkL84G7/oP8XYY=";
-
-    nativeBuildInputs = [
-      jq
-      python
-    ];
-
-    postPatch = ''
-      ${jq}/bin/jq '. += {"version": "${version}"}' < package.json > package.json.tmp
-      mv package.json.tmp package.json
-    '';
-
-    installPhase = ''
-      mkdir -p $out/static
-      cp -R pyca/ui/static/* $out/static/
-    '';
-  };
-
-in
-python3.pkgs.buildPythonApplication rec {
-  pname = "pyca";
-  version = "4.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "opencast";
-    repo = "pyCA";
-    rev = "v${version}";
-    sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python.pkgs; [
-    pycurl
-    python-dateutil
-    configobj
-    sqlalchemy
-    sdnotify
-    psutil
-    flask
-    prometheus-client
-  ];
-
-  postPatch = ''
-    sed -i -e 's#static_folder=.*#static_folder="${frontend}/static")#' pyca/ui/__init__.py
-  '';
-
-  pythonImportsCheck = [ "pyca" ];
-
-  passthru = {
-    inherit frontend;
-  };
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Fully functional Opencast capture agent written in Python";
-    mainProgram = "pyca";
-    homepage = "https://github.com/opencast/pyCA";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ pmiddend ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0c4bfdfc1b98..3f11e1e8ad0e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2013,6 +2013,7 @@ mapAliases {
   purple-slack = throw "'purple-slack' has been renamed to/replaced by 'pidginPackages.purple-slack'"; # Converted to throw 2025-10-27
   purple-vk-plugin = throw "'purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found."; # Added 2025-09-17
   purple-xmpp-http-upload = throw "'purple-xmpp-http-upload' has been renamed to/replaced by 'pidginPackages.purple-xmpp-http-upload'"; # Converted to throw 2025-10-27
+  pyca = throw "'pyca' was removed, because it was hard to maintain and not required by anything"; # Added 2026-07-31
   pyCA = warnAlias "'pyCA' was renamed to 'pyca'" pyca; # Added 2026-02-12
   pylint-exit = throw "'pylint-exit' was removed as it dependent on m2r which was removed."; # Added 2026-05-27
   pyload-ng = throw "'pyload-ng' has been removed due to vulnerabilities and being unmaintained"; # Added 2026-03-21
