From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqattack: init at 0.1.2
Date: Thu, 09 Jul 2026 10:06:32 +0000
Message-ID: <539931.patch.41f364a3e675@nixpkgs.nixlore.dev>
In-Reply-To: <539931@nixpkgs.nixlore.dev>
References: <539931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539931/commits/41f364a3e675ee5bd1f70cf00c15eaad0af15dd5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MQTT penetration testing tool

https://github.com/affolter-engineering/mqattack
---
 pkgs/by-name/mq/mqattack/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mq/mqattack/package.nix

diff --git a/pkgs/by-name/mq/mqattack/package.nix b/pkgs/by-name/mq/mqattack/package.nix
new file mode 100644
index 000000000000..bbfe3f465a6a
--- /dev/null
+++ b/pkgs/by-name/mq/mqattack/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mqattack";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "affolter-engineering";
+    repo = "mqattack";
+    tag = finalAttrs.version;
+    hash = "sha256-kUZatTjjpBpyrZ//JHDSki6oXVGunH0thgY0+q3wFyM=";
+  };
+
+  cargoHash = "sha256-V1RKag4AZhYaTY9vzt56F19qMAAt3BTdAliu1uKbVwQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MQTT penetration testing tool";
+    homepage = "https://github.com/affolter-engineering/mqattack";
+    changelog = "https://github.com/affolter-engineering/mqattack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "mqattack";
+  };
+})
