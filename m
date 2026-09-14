From: "Mr. why" <silicalet@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlink-cli: init at 0.1.18
Date: Mon, 14 Sep 2026 03:13:21 +0000
Message-ID: <563077.patch.c4b050da85c3@nixpkgs.nixlore.dev>
In-Reply-To: <563077@nixpkgs.nixlore.dev>
References: <563077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563077/commits/c4b050da85c37009f7ef253eca9451b5b54afc00
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official GitLink (确实开源) CLI tool, a cobra-based Go CLI covering
repository management, issue tracking, pull requests, CI/CD, search, and
AI-powered workflows for gitlink.org.cn.

Upstream also distributes npm wrappers and prebuilt binaries; this builds
the Go binary from the v0.1.18 release tag source.

https://github.com/ccfos/gitlink-cli/releases/tag/v0.1.18

Assisted-by: Oh My Pi (glm-5.3)
Assisted-by: Oh My Pi (gpt-6-astra)
Assisted-by: Oh My Pi (deepseek-flash)
---
 pkgs/by-name/gi/gitlink-cli/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlink-cli/package.nix

diff --git a/pkgs/by-name/gi/gitlink-cli/package.nix b/pkgs/by-name/gi/gitlink-cli/package.nix
new file mode 100644
index 000000000000..e3122c3c0829
--- /dev/null
+++ b/pkgs/by-name/gi/gitlink-cli/package.nix
@@ -0,0 +1,50 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitlink-cli";
+  version = "0.1.18";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ccfos";
+    repo = "gitlink-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SPOrTZG2/9Q501CovTetU+CrcytHUcc+xpqTyMBkXsE=";
+  };
+
+  vendorHash = "sha256-lmQ2QsfxZxgp67vSxHGWNMOgdXPLfKVIDqfVAlIY2S0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/gitlink-org/gitlink-cli/cmd.Version=${finalAttrs.src.tag}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for the GitLink (确实开源) code hosting platform";
+    longDescription = ''
+      The official GitLink CLI tool — built for humans and AI Agents. Covers
+      repository management, issue tracking, pull requests, CI/CD, and
+      AI-powered workflows.
+    '';
+    homepage = "https://github.com/ccfos/gitlink-cli";
+    changelog = "https://github.com/ccfos/gitlink-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mulan-psl2;
+    mainProgram = "gitlink-cli";
+    maintainers = with lib.maintainers; [ silicalet ];
+  };
+})
