From: "Alex E" <alex@reclaimprotocol.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telego: init at 0.5.4
Date: Thu, 27 Aug 2026 21:12:18 +0000
Message-ID: <557166.patch.ba06a5d2c5c2@nixpkgs.nixlore.dev>
In-Reply-To: <557166@nixpkgs.nixlore.dev>
References: <557166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557166/commits/ba06a5d2c5c238d8e60876e010778632422083c4
X-GitHub-Login: Scratch-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/te/telego/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/te/telego/package.nix

diff --git a/pkgs/by-name/te/telego/package.nix b/pkgs/by-name/te/telego/package.nix
new file mode 100644
index 000000000000..0831ed1a0979
--- /dev/null
+++ b/pkgs/by-name/te/telego/package.nix
@@ -0,0 +1,55 @@
+{
+  buildGo127Module,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+}:
+
+# Telego requires Go 1.27 in go.mod.
+buildGo127Module (finalAttrs: {
+  pname = "telego";
+  version = "0.5.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Scratch-net";
+    repo = "telego";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VY8rwxVdJy3x0W547yJBOC/m3XioAC/DZ/iBJONTgE0=";
+  };
+
+  vendorHash = "sha256-1DOS0O2lB3ByEp/x+1TwvreBjqA+C8X7W2Ch4jdLZ74=";
+
+  subPackages = [ "cmd/telego" ];
+
+  # Build only the command, but run the complete repository test suite.
+  preCheck = ''
+    unset subPackages
+  '';
+
+  tags = [
+    "poll_opt"
+    "gc_opt"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "High-performance Telegram MTProxy with TLS fronting and WEB protocol support";
+    homepage = "https://github.com/Scratch-net/telego";
+    changelog = "https://github.com/Scratch-net/telego/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "telego";
+    maintainers = with lib.maintainers; [ scratch-net ];
+    platforms = lib.platforms.linux;
+  };
+})
