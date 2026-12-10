From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stacs: remove
Date: Thu, 10 Dec 2026 09:44:00 +0000
Message-ID: <600259.patch.2b7016afc01e@nixpkgs.nixlore.dev>
In-Reply-To: <600259@nixpkgs.nixlore.dev>
References: <600259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600259/commits/2b7016afc01ec896977f1e609331256592533b3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer maintained
---
 pkgs/by-name/st/stacs/package.nix | 60 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/st/stacs/package.nix

diff --git a/pkgs/by-name/st/stacs/package.nix b/pkgs/by-name/st/stacs/package.nix
deleted file mode 100644
index b8f0c3c71bf2..000000000000
--- a/pkgs/by-name/st/stacs/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  libarchive,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "stacs";
-  version = "0.5.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "stacscan";
-    repo = "stacs";
-    tag = finalAttrs.version;
-    hash = "sha256-u0yFzId5RAOnJfTDPRUc8E624zIWyCDe3/WlrJ5iuxA=";
-  };
-
-  # remove upstream workaround for darwin
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'if platform.system() == "Darwin":' "if False:"
-  '';
-
-  buildInputs = [ libarchive ];
-
-  build-system = with python3.pkgs; [
-    pybind11
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = with python3.pkgs; [
-    click
-    colorama
-    pydantic_1
-    yara-python
-    zstandard
-  ];
-
-  pythonRelaxDeps = [ "yara-python" ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "stacs"
-  ];
-
-  meta = {
-    description = "Static token and credential scanner";
-    mainProgram = "stacs";
-    homepage = "https://github.com/stacscan/stacs";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 241af6af5bd5..d2bc259733fd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2688,6 +2688,7 @@ mapAliases {
   ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
   stac-validator = warnAlias "'stac-validator' has been renamed to 'stac-valid', following upstream's rename" stac-valid; # Added 2026-11-21
   stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-11-08
+  stacs = throw "'stacs' has been removed as it is no longer maintained"; # Added 2026-11-21
   stalwart = warnAlias "`stalwart` is currently pinned to `0.15.5`. If `0.16.x` is needed, it is available as `stalwart_0_16`. Note: `stalwart_0_16` is not compatible with `services.stalwart` at this time." stalwart_0_15;
   stalwart-mail = warnAlias "'stalwart-mail' has been renamed to/replaced by 'stalwart'" stalwart; # Added 2026-01-19
   stardust-xr-kiara = throw "" "'stardust-xr-kiara' has been removed as it is no longer compatible with the latest versions of the Stardust XR server"; # Added 2026-07-04
