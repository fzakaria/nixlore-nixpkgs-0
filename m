From: "takeaship" <spiral.spirit.spider@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apm-cli: include runtime setup scripts
Date: Mon, 31 Aug 2026 13:54:52 +0000
Message-ID: <558404.patch.ee8e2fe01c40@nixpkgs.nixlore.dev>
In-Reply-To: <558404@nixpkgs.nixlore.dev>
References: <558404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558404/commits/ee8e2fe01c409ef7cde46e25f36ad76b16668547
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.4)
Assisted-by: OpenAI Codex (GPT-5.6-sol)
Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ap/apm-cli/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index 23d53fde4dbc..12430503cde0 100644
--- a/pkgs/by-name/ap/apm-cli/package.nix
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -78,12 +78,34 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "apm_cli"
   ];
 
+  postInstall = ''
+    install -Dm755 -t "$out/share/apm-cli/scripts/runtime" scripts/runtime/*
+    install -Dm755 -t "$out/share/apm-cli/scripts" scripts/github-token-helper.sh
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
 
   doInstallCheck = true;
 
+  postInstallCheck = ''
+        test -f "$out/share/apm-cli/scripts/runtime/setup-common.sh"
+        test -f "$out/share/apm-cli/scripts/github-token-helper.sh"
+
+        ${python3Packages.python.interpreter} - <<'PY'
+    from apm_cli.runtime.manager import RuntimeManager
+
+    manager = RuntimeManager()
+
+    assert manager.get_common_script()
+    assert manager.get_token_helper_script()
+
+    for runtime_info in manager.supported_runtimes.values():
+        assert manager.get_embedded_script(runtime_info["script"])
+    PY
+  '';
+
   meta = {
     description = "Agent Package Manager";
     homepage = "https://github.com/microsoft/apm";
