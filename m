From: "Kevin Pita" <gitkevin@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ku: init at 0.7.0
Date: Fri, 19 Jun 2026 22:47:43 +0000
Message-ID: <533454.patch.601096b5296b@nixpkgs.nixlore.dev>
In-Reply-To: <533454@nixpkgs.nixlore.dev>
References: <533454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533454/commits/601096b5296bcd0ef301694ae9d5816213799d38
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/ku/package.nix | 44 ++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ku/ku/package.nix

diff --git a/pkgs/by-name/ku/ku/package.nix b/pkgs/by-name/ku/ku/package.nix
new file mode 100644
index 000000000000..4f8dddef0f61
--- /dev/null
+++ b/pkgs/by-name/ku/ku/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGo126Module,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGo126Module (finalAttrs: {
+  pname = "ku";
+  version = "0.7.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bjarneo";
+    repo = "ku";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LJ078zRCjz+h8GbDuQiOTxfSajX4b/XxeL+FwYDqT8s=";
+  };
+
+  vendorHash = "sha256-0gLwvJSEMgCw23YG8rMzoI7ubo0I5nvguex2HBJE1dU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, keyboard-driven Kubernetes TUI";
+    homepage = "https://github.com/bjarneo/ku";
+    changelog = "https://github.com/bjarneo/ku/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kevinpita ];
+    mainProgram = "ku";
+    platforms = lib.platforms.unix;
+  };
+})
