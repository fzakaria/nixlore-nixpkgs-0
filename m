From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvx: init at 0-unstable-2026-10-04
Date: Mon, 05 Oct 2026 07:05:09 +0000
Message-ID: <570409.patch.cbbe7d574ead@nixpkgs.nixlore.dev>
In-Reply-To: <570409@nixpkgs.nixlore.dev>
References: <570409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570409/commits/cbbe7d574eade433a75debbcb25ad6f4d24c44b4
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVX is a cross-platform micro-VM sandbox for agentic workloads.
It orchestrates OpenVMM to run untrusted code inside a lightweight
virtual machine with KVM or MSHV as the hypervisor backend.

Assisted-by: Claude Code CLI ([Claude Sonnet 4.6](https://models.dev/models/anthropic/claude-sonnet-4-6/))
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
Assisted-by: OpenAI Codex (GPT-6)
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/nv/nvx/openvmm-path.patch | 22 +++++++++
 pkgs/by-name/nv/nvx/package.nix        | 65 ++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvx/openvmm-path.patch
 create mode 100644 pkgs/by-name/nv/nvx/package.nix

diff --git a/pkgs/by-name/nv/nvx/openvmm-path.patch b/pkgs/by-name/nv/nvx/openvmm-path.patch
new file mode 100644
index 000000000000..d08ee6e1b072
--- /dev/null
+++ b/pkgs/by-name/nv/nvx/openvmm-path.patch
@@ -0,0 +1,22 @@
+diff --git a/scripts/nvx_tools/common.py b/scripts/nvx_tools/common.py
+--- a/scripts/nvx_tools/common.py
++++ b/scripts/nvx_tools/common.py
+@@ -68,17 +68,7 @@
+
+
+ def openvmm_binary_path() -> Path:
+-    executable = (
+-        OpenVMMBuildConstants.WINDOWS_BINARY_NAME
+-        if os.name == "nt"
+-        else OpenVMMBuildConstants.BINARY_NAME
+-    )
+-    return (
+-        OpenVMMBuildConstants.DIRECTORY
+-        / OpenVMMBuildConstants.TARGET_DIRECTORY_NAME
+-        / OpenVMMBuildConstants.BUILD_PROFILE
+-        / executable
+-    )
++    return Path(require_tool("openvmm"))
+
+
+ @dataclass(frozen=True)
diff --git a/pkgs/by-name/nv/nvx/package.nix b/pkgs/by-name/nv/nvx/package.nix
new file mode 100644
index 000000000000..695dad974901
--- /dev/null
+++ b/pkgs/by-name/nv/nvx/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  openvmm,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nvx";
+  version = "0-unstable-2026-10-04";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "nvx";
+    tag = "v0.1.0-dev.9653b1e1419b";
+    hash = "sha256-qctSGiirhXW50BwaMlzBlSgY3RC4BUhXPTW1tDgOLrM=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  patches = [
+    ./openvmm-path.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install --directory "$out/bin" "$out/share/nvx"
+    install --mode=0755 scripts/nvx.py "$out/share/nvx/nvx.py"
+    cp --recursive scripts/nvx_tools "$out/share/nvx/nvx_tools"
+    makeWrapper "${lib.getExe python3}" "$out/bin/nvx" \
+      --add-flags "$out/share/nvx/nvx.py" \
+      --set PYTHONPATH "$out/share/nvx" \
+      --prefix PATH : "${lib.makeBinPath [ openvmm ]}"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform micro-VM sandbox for agentic workloads";
+    longDescription = ''
+      NVX creates hardware-enforced, isolated micro-VM sandboxes for agentic
+      workloads. It orchestrates OpenVMM to run untrusted code inside a
+      lightweight virtual machine with KVM or MSHV as the hypervisor backend.
+    '';
+    homepage = "https://github.com/microsoft/nvx";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sheeeng
+    ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "nvx";
+  };
+})
