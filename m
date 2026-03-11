From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-transcripts: init at 0.6
Date: Wed, 11 Mar 2026 22:40:04 +0000
Message-ID: <499061.patch.83741278af5d@nixpkgs.nixlore.dev>
In-Reply-To: <499061@nixpkgs.nixlore.dev>
References: <499061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499061/commits/83741278af5d33961ba2e4b50a4dfb3d4ab83b22
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/claude-code-transcripts/package.nix    | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-code-transcripts/package.nix

diff --git a/pkgs/by-name/cl/claude-code-transcripts/package.nix b/pkgs/by-name/cl/claude-code-transcripts/package.nix
new file mode 100644
index 000000000000..8d6180ab373c
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-transcripts/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "claude-code-transcripts";
+  version = "0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "claude-code-transcripts";
+    tag = finalAttrs.version;
+    hash = "sha256-MCs8B00K/D4rO4kWi3PlATo44rvBlQWYF7gU2c5tFrk=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'uv_build>=0.9.7,<0.10.0' 'uv_build'
+  '';
+
+  build-system = with python3Packages; [ uv-build ];
+  dependencies = with python3Packages; [
+    click
+    click-default-group
+    httpx
+    jinja2
+    markdown
+    questionary
+  ];
+
+  pythonImportsCheck = [ "claude_code_transcripts" ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-httpx
+    syrupy
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tools for publishing transcripts for Claude Code sessions";
+    homepage = "https://github.com/simonw/claude-code-transcripts";
+    changelog = "https://github.com/simonw/claude-code-transcripts/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "claude-code-transcripts";
+    maintainers = with lib.maintainers; [ winter ];
+  };
+})
