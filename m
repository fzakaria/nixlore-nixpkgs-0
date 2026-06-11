From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mozphab: drop
Date: Thu, 11 Jun 2026 20:06:19 +0000
Message-ID: <530844.patch.b8a9251278ac@nixpkgs.nixlore.dev>
In-Reply-To: <530844@nixpkgs.nixlore.dev>
References: <530844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530844/commits/b8a9251278ac9a7f2b3317b9cd210b7f09e884b5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mo/mozphab/package.nix | 91 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 91 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mozphab/package.nix

diff --git a/pkgs/by-name/mo/mozphab/package.nix b/pkgs/by-name/mo/mozphab/package.nix
deleted file mode 100644
index 45d4f9307543..000000000000
--- a/pkgs/by-name/mo/mozphab/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-
-  # tests
-  git,
-  mercurial,
-  patch,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "mozphab";
-  version = "1.9.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mozilla-conduit";
-    repo = "review";
-    tag = finalAttrs.version;
-    hash = "sha256-CVpsq9YoEww47uruHYEsJk9YQ39ZFQsMdL0nBc8AHUM=";
-  };
-
-  build-system = with python3.pkgs; [
-    setuptools
-    setuptools-scm
-  ];
-
-  pythonRelaxDeps = [ "glean-sdk" ];
-
-  dependencies = with python3.pkgs; [
-    colorama
-    distro
-    glean-sdk
-    packaging
-    python-hglib
-    sentry-sdk
-    setuptools
-  ];
-
-  nativeCheckInputs = [
-    git
-    mercurial
-    patch
-  ]
-  ++ (with python3.pkgs; [
-    callee
-    immutabledict
-    hg-evolve
-    mock
-    pytestCheckHook
-  ]);
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  disabledTests = [
-    # AttributeError: 'called_once' is not a valid assertion.
-    "test_commit"
-    # AttributeError: 'not_called' is not a valid assertion.
-    "test_finalize_no_evolve"
-    "test_patch"
-  ];
-
-  disabledTestPaths = [
-    # codestyle doesn't matter to us
-    "tests/test_style.py"
-    # integration tests try to submit changes, which requires network access
-    "tests/test_integration_git.py"
-    "tests/test_integration_hg.py"
-    "tests/test_integration_hg_dag.py"
-    "tests/test_integration_patch.py"
-    "tests/test_integration_reorganise.py"
-    "tests/test_sentry.py"
-  ];
-
-  meta = {
-    description = "Phabricator CLI from Mozilla to support submission of a series of commits";
-    mainProgram = "moz-phab";
-    longDescription = ''
-      moz-phab is a custom command-line tool, which communicates to
-      Phabricator’s API, providing several conveniences, including support for
-      submitting series of commits.
-    '';
-    homepage = "https://moz-conduit.readthedocs.io/en/latest/phabricator-user.html";
-    license = lib.licenses.mpl20;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 244fbb2fdfa1..8c75158fee40 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1496,6 +1496,7 @@ mapAliases {
   morty = throw "morty has been removed, as searxng removed support for it and it was unmaintained."; # Added 2025-09-26
   move-mount-beneath = throw "move-mount-beneath has been removed, it is now superseded by util-linux's mount"; # Added 2026-05-19
   moz-phab = throw "'moz-phab' has been renamed to/replaced by 'mozphab'"; # Converted to throw 2025-10-27
+  mozphab = throw "'mozphab' has been removed due to being broken and unmaintained in nixpkgs"; # Added 2026-06-11
   mp3splt = throw "'mp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
   mpage = throw "'mpage' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   mpc-cli = throw "'mpc-cli' has been renamed to/replaced by 'mpc'"; # Converted to throw 2025-10-27
