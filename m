From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parley: init at 0.5.0
Date: Wed, 30 Sep 2026 08:25:20 +0000
Message-ID: <568531.patch.56169403d3b9@nixpkgs.nixlore.dev>
In-Reply-To: <568531@nixpkgs.nixlore.dev>
References: <568531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568531/commits/56169403d3b9bc3ef62ac7dbcf868de89aef880d
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Claude Opus 5.5)
---
 pkgs/by-name/pa/parley/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pa/parley/package.nix

diff --git a/pkgs/by-name/pa/parley/package.nix b/pkgs/by-name/pa/parley/package.nix
new file mode 100644
index 000000000000..5139b5824185
--- /dev/null
+++ b/pkgs/by-name/pa/parley/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitea,
+  buildGo127Module,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "parley";
+  version = "0.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "git.mills.io";
+    owner = "prologic";
+    repo = "parley";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DnoVNqCuhLHeU+puICZzIEYK9Tw02daFQ9VHkSo9kpQ=";
+  };
+
+  vendorHash = "sha256-siSavE8i/Rh6LfI+HXhyKsPrbfyncJCcEYJsA4KZ378=";
+
+  subPackages = [
+    "cmd/parleyd"
+    "cmd/parleyctl"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Federated, decentralised chat that speaks plain IRC";
+    homepage = "https://git.mills.io/prologic/parley";
+    changelog = "https://git.mills.io/prologic/parley/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pinpox ];
+    mainProgram = "parleyd";
+  };
+})
