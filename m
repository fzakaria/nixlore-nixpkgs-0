From: "Mohamed Hisham Abdelzaher" <mohamed.hisham.abdelzaher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openskills: init at 1.5.0
Date: Mon, 16 Feb 2026 19:21:37 +0000
Message-ID: <491121.patch.3c0b886105f4@nixpkgs.nixlore.dev>
In-Reply-To: <491121@nixpkgs.nixlore.dev>
References: <491121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491121/commits/3c0b886105f41893ee4bff1ab69aeba8005d364b
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openskills/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/op/openskills/package.nix

diff --git a/pkgs/by-name/op/openskills/package.nix b/pkgs/by-name/op/openskills/package.nix
new file mode 100644
index 000000000000..959ed8a04c09
--- /dev/null
+++ b/pkgs/by-name/op/openskills/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "openskills";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "numman-ali";
+    repo = "openskills";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rOrLi43J+w6XBRZYYwlDPl8RqU7Zhr45B9UyP6Xarj0=";
+  };
+
+  npmDepsHash = "sha256-3ESEmIuCw/zdTW92Y7tJlRs5sKnu2+7O9HkeX9aKfS4=";
+
+  doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Universal skills loader for AI coding agents";
+    longDescription = ''
+      OpenSkills brings Anthropic's skills system to every AI coding
+      agent — Claude Code, Cursor, Windsurf, Aider, Codex, and anything
+      that can read AGENTS.md. Think of it as the universal installer for SKILL.md.
+    '';
+    homepage = "https://github.com/numman-ali/openskills";
+    changelog = "https://github.com/numman-ali/openskills/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/numman-ali/openskills/releases";
+    license = lib.licenses.asl20;
+    mainProgram = "openskills";
+    maintainers = with lib.maintainers; [ MH0386 ];
+  };
+})
