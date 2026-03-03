From: "Ian Macalinao" <github@igm.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wacli: init at 0.20.0
Date: Tue, 03 Mar 2026 02:52:00 +0000
Message-ID: <496066.patch.32ed477d6245@nixpkgs.nixlore.dev>
In-Reply-To: <496066@nixpkgs.nixlore.dev>
References: <496066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496066/commits/32ed477d6245366238d227dde4668d8a6a4aa873
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wacli/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/wa/wacli/package.nix

diff --git a/pkgs/by-name/wa/wacli/package.nix b/pkgs/by-name/wa/wacli/package.nix
new file mode 100644
index 000000000000..00f3d312ec84
--- /dev/null
+++ b/pkgs/by-name/wa/wacli/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoLatestModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoLatestModule (finalAttrs: {
+  pname = "wacli";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "openclaw";
+    repo = "wacli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hbJcS22EtgxgJ0wK3dlqkBF/FTAs4zdOthr3st/4x3o=";
+  };
+
+  vendorHash = "sha256-E/LnctFkSYMctq2wJaCjjUip7UPniNVEVwxQ6ewUIxo=";
+
+  # Enables SQLite FTS5 (full-text search) in mattn/go-sqlite3 for message history search
+  tags = [ "sqlite_fts5" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  subPackages = [ "cmd/wacli" ];
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "WhatsApp CLI built on whatsmeow";
+    homepage = "https://github.com/openclaw/wacli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ macalinao ];
+    mainProgram = "wacli";
+  };
+})
