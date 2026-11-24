From: "Woojong Koh" <1053445+wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crashgate: init at 0.1.0
Date: Tue, 24 Nov 2026 00:18:25 +0000
Message-ID: <592343.patch.7b45d3153ff8@nixpkgs.nixlore.dev>
In-Reply-To: <592343@nixpkgs.nixlore.dev>
References: <592343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592343/commits/7b45d3153ff83f6eff03f53033145252b673721f
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/cr/crashgate/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/cr/crashgate/package.nix

diff --git a/pkgs/by-name/cr/crashgate/package.nix b/pkgs/by-name/cr/crashgate/package.nix
new file mode 100644
index 000000000000..92297d4d3e79
--- /dev/null
+++ b/pkgs/by-name/cr/crashgate/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "crashgate";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "wjkoh";
+    repo = "crashgate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NYxdTHR/IYNMS7R9YpEBYhRDEhCFlUPRhLU/EQRlrDs=";
+  };
+
+  vendorHash = null;
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Read-only deep-crash margin and tax-loss harvest watchdog for hledger";
+    homepage = "https://github.com/wjkoh/crashgate";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wjkoh ];
+    mainProgram = "crashgate";
+  };
+})
