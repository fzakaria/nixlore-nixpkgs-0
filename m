From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] charmcraft: remove package
Date: Thu, 18 Sep 2025 10:31:05 +0000
Message-ID: <443998.patch.9fb12a78aa3e@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/9fb12a78aa3e091e05864d43b12bb678c19769d9
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/charmcraft/package.nix | 142 -------------------------
 pkgs/top-level/aliases.nix             |   1 +
 2 files changed, 1 insertion(+), 142 deletions(-)
 delete mode 100644 pkgs/by-name/ch/charmcraft/package.nix

diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
deleted file mode 100644
index 38b79cf0b262..000000000000
--- a/pkgs/by-name/ch/charmcraft/package.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{
-  lib,
-  gitMinimal,
-  python3,
-  fetchFromGitHub,
-  nix-update-script,
-  cacert,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-  stdenv,
-}:
-let
-  version = "4.10.0";
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      craft-application = super.craft-application.overridePythonAttrs (old: {
-        inherit version;
-        src = fetchFromGitHub {
-          owner = "canonical";
-          repo = "craft-application";
-          tag = version;
-          hash = "sha256-9M49/XQuWwKuQqseleTeZYcrwd/S16lNCljvlVsoXbs=";
-        };
-
-        postPatch = ''
-          substituteInPlace pyproject.toml --replace-fail "setuptools==75.8.0" "setuptools"
-          substituteInPlace craft_application/git/_git_repo.py --replace-fail "/snap/core22/current/etc/ssl/certs" "${cacert}/etc/ssl/certs"
-        '';
-
-        disabledTestPaths = [
-          # These tests assert outputs of commands that assume Ubuntu-related output.
-          "tests/unit/services/test_lifecycle.py"
-        ];
-
-        disabledTests =
-          old.disabledTests
-          ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-            "test_process_grammar_full"
-          ];
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "charmcraft";
-  version = "3.5.3";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "canonical";
-    repo = "charmcraft";
-    tag = version;
-    hash = "sha256-SPWbHyHp1SIwDmcpBftUJ7SXggkGsxPvZyfRVm67KFM=";
-  };
-
-  postPatch = ''
-    substituteInPlace charmcraft/__init__.py --replace-fail "dev" "${version}"
-  '';
-
-  dependencies = with python.pkgs; [
-    craft-application
-    craft-cli
-    craft-parts
-    craft-platforms
-    craft-providers
-    craft-store
-    distro
-    docker
-    humanize
-    jinja2
-    jsonschema
-    pip
-    pydantic
-    python-dateutil
-    pyyaml
-    requests
-    requests-toolbelt
-    requests-unixsocket
-    snap-helpers
-    tabulate
-    urllib3
-  ];
-
-  build-system = with python.pkgs; [ setuptools-scm ];
-
-  pythonRelaxDeps = [
-    "urllib3"
-    "craft-application"
-    "pip"
-    "pydantic"
-  ];
-
-  nativeCheckInputs =
-    with python.pkgs;
-    [
-      freezegun
-      hypothesis
-      pyfakefs
-      pytest-check
-      pytest-mock
-      pytest-subprocess
-      pytestCheckHook
-      responses
-      setuptools
-    ]
-    ++ [
-      cacert
-      gitMinimal
-      versionCheckHook
-      writableTmpDirAsHomeHook
-    ];
-
-  enabledTestPaths = [ "tests/unit" ];
-
-  disabledTests = [
-    # Relies upon the `charm` tool being installed
-    "test_validate_missing_charm"
-    "test_read_charm_from_yaml_file_self_contained_success[full-bases.yaml]"
-    "test_read_charm_from_yaml_file_self_contained_success[full-platforms.yaml]"
-  ];
-
-  versionCheckProgramArg = "--version";
-  versionCheckKeepEnvironment = [ "SSL_CERT_FILE" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    mainProgram = "charmcraft";
-    description = "Build and publish Charmed Operators for deployment with Juju";
-    homepage = "https://github.com/canonical/charmcraft";
-    changelog = "https://github.com/canonical/charmcraft/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a723797e6fc1..b2052a052ebe 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -596,6 +596,7 @@ mapAliases {
   cgal_4 = throw "cgal_4 has been removed as it is obsolete use cgal instead"; # Added 2024-12-30
 
   challenger = taler-challenger; # Added 2024-09-04
+  charmcraft = throw "charmcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # added 2025-09-18
   check_smartmon = nagiosPlugins.check_smartmon; # Added 2024-05-03
   check_systemd = nagiosPlugins.check_systemd; # Added 2024-05-03
   check_zfs = nagiosPlugins.check_zfs; # Added 2024-05-03
