From: "Alexander Nortung" <alexander.nortung@oakdigital.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack-cli-official: init at 4.2.0
Date: Mon, 08 Jun 2026 08:50:21 +0000
Message-ID: <529438.patch.06e2d18dd9ff@nixpkgs.nixlore.dev>
In-Reply-To: <529438@nixpkgs.nixlore.dev>
References: <529438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529438/commits/06e2d18dd9ffde356c7779e9f8ab0b0b04e6d47e
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode <openai/gpt-5.4>
---
 .../by-name/sl/slack-cli-official/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sl/slack-cli-official/package.nix

diff --git a/pkgs/by-name/sl/slack-cli-official/package.nix b/pkgs/by-name/sl/slack-cli-official/package.nix
new file mode 100644
index 000000000000..70421245cf98
--- /dev/null
+++ b/pkgs/by-name/sl/slack-cli-official/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "slack-cli-official";
+  version = "4.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "slackapi";
+    repo = "slack-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5mI0pJ/QSU+gh1Lx7ss5xRWMOafYOfku3CAe2gD+UIM=";
+  };
+
+  vendorHash = "sha256-Xdb2TrvStvxzbY18obNV3GESoVtwp3Q1+7mhJ1WMvXY=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-X github.com/slackapi/slack-cli/internal/version.Version=v${finalAttrs.version}"
+  ];
+
+  # As per the usage documentation of this package, it expects the program to be named `slack`
+  postInstall = ''
+    mv "$out/bin/slack-cli" "$out/bin/slack"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Official Slack developer CLI";
+    homepage = "https://docs.slack.dev/tools/slack-cli/";
+    downloadPage = "https://github.com/slackapi/slack-cli";
+    changelog = "https://github.com/slackapi/slack-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    mainProgram = "slack";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ alexnortung ];
+  };
+})
