From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mc-monitor: init at 0.18.1
Date: Thu, 24 Sep 2026 14:21:47 +0000
Message-ID: <566525.patch.5327ce875bf2@nixpkgs.nixlore.dev>
In-Reply-To: <566525@nixpkgs.nixlore.dev>
References: <566525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566525/commits/5327ce875bf283b687bb88642ee91b7067bebb68
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mc-monitor/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mc/mc-monitor/package.nix

diff --git a/pkgs/by-name/mc/mc-monitor/package.nix b/pkgs/by-name/mc/mc-monitor/package.nix
new file mode 100644
index 000000000000..bc5c5526b3bb
--- /dev/null
+++ b/pkgs/by-name/mc/mc-monitor/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mc-monitor";
+  version = "0.18.1";
+
+  src = fetchFromGitHub {
+    owner = "itzg";
+    repo = "mc-monitor";
+    tag = finalAttrs.version;
+    hash = "sha256-aVcP2aHDwy/Z80FchyvLPT2040n97j9YuF8ThJEOsL0=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-TgurVZ+CT0HgNwZTqoQ1dCmrgfMxXYkSAP9xtKzO3js=";
+
+  # Upstream tests require network access
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Monitor status of Minecraft servers";
+    homepage = "https://github.com/itzg/mc-monitor";
+    changelog = "https://github.com/itzg/mc-monitor/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ shunueda ];
+    mainProgram = "mc-monitor";
+  };
+})
