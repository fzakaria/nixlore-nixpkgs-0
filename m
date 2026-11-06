From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.anthropic_0: drop
Date: Fri, 06 Nov 2026 01:24:59 +0000
Message-ID: <583840.patch.03bcb769b8ae@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/03bcb769b8ae33eebae2da7bfd097f35b5b8c68e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anthropic/0.nix            | 146 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 1 insertion(+), 148 deletions(-)
 delete mode 100644 pkgs/development/python-modules/anthropic/0.nix

diff --git a/pkgs/development/python-modules/anthropic/0.nix b/pkgs/development/python-modules/anthropic/0.nix
deleted file mode 100644
index ff2ed6a84fce..000000000000
--- a/pkgs/development/python-modules/anthropic/0.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  stdenv,
-
-  # build-system
-  hatch-fancy-pypi-readme,
-  hatchling,
-
-  # dependencies
-  anyio,
-  distro,
-  docstring-parser,
-  httpx,
-  jiter,
-  pydantic,
-  sniffio,
-  typing-extensions,
-
-  # optional dependencies
-  google-auth,
-  boto3,
-  botocore,
-  aiohttp,
-  httpx-aiohttp,
-
-  # tests
-  dirty-equals,
-  http-snapshot,
-  inline-snapshot,
-  nest-asyncio,
-  pytest-asyncio,
-  pytest-xdist,
-  pytestCheckHook,
-  respx,
-  writableTmpDirAsHomeHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "anthropic";
-  version = "0.125.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "anthropics";
-    repo = "anthropic-sdk-python";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-bNB8tVjFegfRARy8BNLHvBjkpO8YC3Z+DPirADrwyl4=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" hatchling
-  '';
-
-  build-system = [
-    hatchling
-    hatch-fancy-pypi-readme
-  ];
-
-  dependencies = [
-    anyio
-    distro
-    docstring-parser
-    httpx
-    jiter
-    pydantic
-    sniffio
-    typing-extensions
-  ];
-
-  optional-dependencies = {
-    aiohttp = [
-      aiohttp
-      httpx-aiohttp
-    ];
-    bedrock = [
-      boto3
-      botocore
-    ];
-    vertex = [ google-auth ] ++ google-auth.optional-dependencies.requests;
-  };
-
-  nativeCheckInputs = [
-    dirty-equals
-    http-snapshot
-    inline-snapshot
-    nest-asyncio
-    pytest-asyncio
-    pytest-xdist
-    pytestCheckHook
-    respx
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    writableTmpDirAsHomeHook
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
-
-  pythonImportsCheck = [ "anthropic" ];
-
-  disabledTests = [
-    # Test require network access
-    "test_copy_build_request"
-    # Tests try to launch bash and fail
-    "test_bash_session_persistence"
-    "test_bash_timeout"
-    "test_bash_sentinel_not_spoofable"
-    "test_bash_stdin_redirect"
-    "test_bash_session_closed_property"
-    "test_bash_outer_cancel_closes_subprocess_no_stale_state"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Hangs
-    # https://github.com/anthropics/anthropic-sdk-python/issues/1008
-    "test_get_platform"
-
-    # Fail in the sandbox:
-    #   AssertionError: Regex pattern did not match.
-    #     Expected regex: "outside the session's working directory and its other permitted directories"
-    #     Actual message: "path '/nix/var/nix/builds/nix-53257-3010075771/pytest-of-_nixbld1/pytest-0/popen-gw2/test_resolve_path_symlink_out_0/mount/leak': permission denied"
-    "test_resolve_path_absolute_inside_workdir"
-    "test_resolve_path_symlink_out_of_allowed_root_is_rejected"
-  ];
-
-  disabledTestPaths = [
-    # Test require network access
-    "tests/api_resources"
-    "tests/lib/test_bedrock.py"
-  ];
-
-  pytestFlags = [
-    "-Wignore::DeprecationWarning"
-  ];
-
-  meta = {
-    description = "Anthropic's safety-first language model APIs";
-    homepage = "https://github.com/anthropics/anthropic-sdk-python";
-    changelog = "https://github.com/anthropics/anthropic-sdk-python/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = [
-      lib.maintainers.natsukium
-      lib.maintainers.sarahec
-    ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 97ea3beedde1..82285d0af375 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -95,6 +95,7 @@ mapAliases {
   ansible-vault-rw = ansible-vault; # Added 2026-07-10
   ansiconv = throw "ansiconv has been removed because it was archived upstream"; # Added 2026-01-14
   ansiwrap = throw "ansiwrap has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
+  anthropic_0 = throw "'anthropic_0' was removed because Home Assistant no longer needs it"; # added 2026-11-07
   aocd = throw "'aocd' has been renamed to 'advent-of-code-data'"; # Added 2026-10-10
   apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
   APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe4135347c4f..455df3e901bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1185,8 +1185,6 @@ self: super: with self; {
 
   anthropic = callPackage ../development/python-modules/anthropic { };
 
-  anthropic_0 = callPackage ../development/python-modules/anthropic/0.nix { };
-
   antlr4-python3-runtime = callPackage ../development/python-modules/antlr4-python3-runtime {
     inherit (pkgs) antlr4;
   };
