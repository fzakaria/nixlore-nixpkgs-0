From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hcom: init at 0.7.22
Date: Wed, 01 Jul 2026 14:55:23 +0000
Message-ID: <537455.patch.465400d1f10c@nixpkgs.nixlore.dev>
In-Reply-To: <537455@nixpkgs.nixlore.dev>
References: <537455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537455/commits/465400d1f10ca03b338aee5d58f0a691cfbf82d5
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcom/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/hc/hcom/package.nix

diff --git a/pkgs/by-name/hc/hcom/package.nix b/pkgs/by-name/hc/hcom/package.nix
new file mode 100644
index 000000000000..b2f224401eec
--- /dev/null
+++ b/pkgs/by-name/hc/hcom/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hcom";
+  version = "0.7.22";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aannoo";
+    repo = "hcom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nYJ/S6/yNaMU8dJ4NoQbNHa133Ui4mHxc/2Dfmzga90=";
+  };
+
+  cargoHash = "sha256-3wDLq7qymMO5NUK9ekbh9+ij+zp5Ny1lFcxVmHzti+4=";
+
+  doCheck = true;
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Let AI agents message, watch, and spawn each other across terminals";
+    homepage = "https://github.com/aannoo/hcom";
+    changelog = "https://github.com/aannoo/hcom/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "hcom";
+  };
+})
