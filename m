From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slackcli: init at 4.4.0
Date: Fri, 10 Jul 2026 07:28:20 +0000
Message-ID: <540232.patch.70ad951bbac8@nixpkgs.nixlore.dev>
In-Reply-To: <540232@nixpkgs.nixlore.dev>
References: <540232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540232/commits/70ad951bbac88b0356b1b042cf33bfdc05cfc883
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slackcli/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/sl/slackcli/package.nix

diff --git a/pkgs/by-name/sl/slackcli/package.nix b/pkgs/by-name/sl/slackcli/package.nix
new file mode 100644
index 000000000000..be9a5131799c
--- /dev/null
+++ b/pkgs/by-name/sl/slackcli/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "slack-cli";
+  version = "4.4.0";
+
+  src = fetchFromGitHub {
+    owner = "slackapi";
+    repo = "slack-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FvztCf0PKc3ZqQroslg6hYTszHBIeV4W8SueEi2Ccc8=";
+  };
+
+  vendorHash = "sha256-hQHhyRx05dcysOV4KsljlNQ+TEwLsw/obCjHiECDZb0=";
+
+  subPackages = [ "." ];
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/slackapi/slack-cli/internal/version.Version=v${finalAttrs.version}"
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    mv "$out/bin/slack-cli" "$out/bin/slack"
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+    SLACK_DISABLE_TELEMETRY=true "$out/bin/slack" version --skip-update
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Slack command-line interface";
+    homepage = "https://github.com/slackapi/slack-cli";
+    changelog = "https://github.com/slackapi/slack-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mulatta ];
+    mainProgram = "slack";
+  };
+})
