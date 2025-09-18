From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] rockcraft: remove package
Date: Thu, 18 Sep 2025 10:31:06 +0000
Message-ID: <443998.patch.613054f56884@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/613054f56884b13f72c17b248c0f31ab36b25677
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rockcraft/package.nix | 88 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/ro/rockcraft/package.nix

diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
deleted file mode 100644
index 3de6ea09808f..000000000000
--- a/pkgs/by-name/ro/rockcraft/package.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  dpkg,
-  nix-update-script,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "rockcraft";
-  version = "1.13.0";
-
-  src = fetchFromGitHub {
-    owner = "canonical";
-    repo = "rockcraft";
-    rev = version;
-    hash = "sha256-pIOCgOC969Fj3lNnmsb6QTEV8z1KWxrUSsdl6Aogd4Q=";
-  };
-
-  pyproject = true;
-
-  build-system = with python3Packages; [ setuptools-scm ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "setuptools~=80.8.0" "setuptools"
-  '';
-
-  dependencies = with python3Packages; [
-    craft-application
-    craft-archives
-    craft-platforms
-    spdx-lookup
-    tabulate
-  ];
-
-  pythonRelaxDeps = [
-    "craft-providers"
-  ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      craft-platforms
-      pytest-check
-      pytest-mock
-      pytest-subprocess
-      pytestCheckHook
-      versionCheckHook
-      writableTmpDirAsHomeHook
-    ]
-    ++ [ dpkg ];
-
-  enabledTestPaths = [ "tests/unit" ];
-
-  disabledTests = [
-    "test_project_all_platforms_invalid"
-    "test_run_init_flask"
-    "test_run_init_django"
-    # Mock is broken for Unix FHS reasons.
-    "test_run_pack_services"
-    # Later version of craft-application is being used, which adds an
-    # additional kind of file to be ignored, and invalidates a somewhat
-    # static assertion. Can be removed in a later version once rockcraft
-    # catches up with craft-application version.
-    "test_lifecycle_args"
-  ];
-
-  versionCheckProgramArg = "--version";
-  versionCheckKeepEnvironment = [ "SSL_CERT_FILE" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    mainProgram = "rockcraft";
-    description = "Create OCI images using the language from Snapcraft and Charmcraft";
-    homepage = "https://github.com/canonical/rockcraft";
-    changelog = "https://github.com/canonical/rockcraft/releases/tag/${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b2052a052ebe..23fd4b7366cd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2203,6 +2203,7 @@ mapAliases {
   rke2_testing = throw "'rke2_testing' has been removed from nixpkgs as the RKE2 testing channel no longer serves releases"; # Added 2025-06-02
   rl_json = tclPackages.rl_json; # Added 2025-05-03
   rockbox_utility = rockbox-utility; # Added 2022-03-17
+  rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # added 2025-09-18
   rocmPackages_5 = throw "ROCm 5 has been removed in favor of newer versions"; # Added 2025-02-18
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-wayland = throw "'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
