From: "takeaship" <spiral.spirit.spider@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apm-cli: remove runtime script workaround
Date: Fri, 20 Nov 2026 10:10:13 +0000
Message-ID: <590795.patch.21238dfb9c95@nixpkgs.nixlore.dev>
In-Reply-To: <590795@nixpkgs.nixlore.dev>
References: <590795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590795/commits/21238dfb9c95ef730bebaab4df991124cc3119a2
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#558404 added a Nixpkgs-specific workaround to install scripts/runtime/*
and scripts/github-token-helper.sh, patch RuntimeManager's repo_root, and
verify script loading in postInstallCheck while waiting for an upstream
wheel packaging fix (microsoft/apm#3084, microsoft/apm#2764).

Upstream has closed microsoft/apm#3084 and microsoft/apm#2764 as not
planned because the experimental `apm run` / `apm runtime setup` execution
paths are being deprecated rather than expanded in the Python wheel.

Remove the downstream workaround so apm-cli matches the official Python
wheel and does not break when upstream deprecates or removes the runtime
setup scripts.
---
 pkgs/by-name/ap/apm-cli/package.nix | 29 -----------------------------
 1 file changed, 29 deletions(-)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index b77642aefbd9..3f20d9acc79f 100644
--- a/pkgs/by-name/ap/apm-cli/package.nix
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -17,13 +17,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-bMitX/+lDi1ba+TuorfYdN5eSJb0U/vrDuEGLelDwxw=";
   };
 
-  postPatch = ''
-    # The wheel does not include scripts/, so RuntimeManager's
-    # repository-relative fallback does not work after installation.
-    substituteInPlace src/apm_cli/runtime/manager.py \
-      --replace-fail 'repo_root = current_file.parent.parent.parent.parent  # Go up to repo root' 'repo_root = Path("${placeholder "out"}/share/apm-cli")'
-  '';
-
   pythonRelaxDeps = [
     "websockets"
   ];
@@ -80,34 +73,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "apm_cli"
   ];
 
-  postInstall = ''
-    install -Dm755 -t "$out/share/apm-cli/scripts/runtime" scripts/runtime/*
-    install -Dm755 -t "$out/share/apm-cli/scripts" scripts/github-token-helper.sh
-  '';
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
 
   doInstallCheck = true;
 
-  postInstallCheck = ''
-        test -f "$out/share/apm-cli/scripts/runtime/setup-common.sh"
-        test -f "$out/share/apm-cli/scripts/github-token-helper.sh"
-
-        ${python3Packages.python.interpreter} - <<'PY'
-    from apm_cli.runtime.manager import RuntimeManager
-
-    manager = RuntimeManager()
-
-    assert manager.get_common_script()
-    assert manager.get_token_helper_script()
-
-    for runtime_info in manager.supported_runtimes.values():
-        assert manager.get_embedded_script(runtime_info["script"])
-    PY
-  '';
-
   meta = {
     description = "Agent Package Manager";
     homepage = "https://github.com/microsoft/apm";
