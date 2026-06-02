From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flap-alerted: init at 4.5.0
Date: Tue, 02 Jun 2026 13:37:26 +0000
Message-ID: <527136.patch.d91c0ffa10a1@nixpkgs.nixlore.dev>
In-Reply-To: <527136@nixpkgs.nixlore.dev>
References: <527136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527136/commits/d91c0ffa10a1a87cd2a018999b01e28326caa633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef322bf350e637271ed60f863397638d26e43a9f)
---
 pkgs/by-name/fl/flap-alerted/package.nix | 62 ++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/fl/flap-alerted/package.nix

diff --git a/pkgs/by-name/fl/flap-alerted/package.nix b/pkgs/by-name/fl/flap-alerted/package.nix
new file mode 100644
index 000000000000..2eb3bbf60fca
--- /dev/null
+++ b/pkgs/by-name/fl/flap-alerted/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+
+  # modules (https://github.com/Kioubit/FlapAlerted#module-documentation)
+  withHttpApi ? true,
+  withLog ? true,
+  withScript ? true,
+  withWebhook ? true,
+  withCollector ? true,
+  withHistory ? true,
+  withRoaFilter ? false,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "flap-alerted";
+  version = "4.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kioubit";
+    repo = "FlapAlerted";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D4+FLAMt/cHXCks4GQI33ymbZIHzBajpvKU6QQntofk=";
+  };
+
+  vendorHash = null;
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=v${finalAttrs.version}"
+  ];
+
+  tags =
+    lib.optionals (!withHttpApi) [ "disable_mod_httpAPI" ]
+    ++ lib.optionals (!withLog) [ "disable_mod_log" ]
+    ++ lib.optionals (!withScript) [ "disable_mod_script" ]
+    ++ lib.optionals (!withWebhook) [ "disable_mod_webhook" ]
+    ++ lib.optionals (!withCollector) [ "disable_mod_collector" ]
+    ++ lib.optionals (!withHistory) [ "disable_mod_history" ]
+    ++ lib.optionals withRoaFilter [ "mod_roaFilter" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "BGP Update based flap detection & statistics";
+    homepage = "https://github.com/Kioubit/FlapAlerted";
+    changelog = "https://github.com/Kioubit/FlapAlerted/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "FlapAlerted";
+  };
+})
