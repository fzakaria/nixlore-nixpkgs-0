From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] dn42-registry-wizard: init at 0.4.17
Date: Tue, 24 Mar 2026 20:44:45 +0000
Message-ID: <503151.patch.a49d3aeb3524@nixpkgs.nixlore.dev>
In-Reply-To: <503151@nixpkgs.nixlore.dev>
References: <503151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503151/commits/a49d3aeb352473a6c3b07d863d732a38a06f3db2
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c4b71ea84d39d8dfb5b6f8dce1ad334d71a179e)
---
 .../dn/dn42-registry-wizard/package.nix       | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/dn/dn42-registry-wizard/package.nix

diff --git a/pkgs/by-name/dn/dn42-registry-wizard/package.nix b/pkgs/by-name/dn/dn42-registry-wizard/package.nix
new file mode 100644
index 000000000000..df27414acf54
--- /dev/null
+++ b/pkgs/by-name/dn/dn42-registry-wizard/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dn42-registry-wizard";
+  version = "0.4.17";
+
+  src = fetchFromGitHub {
+    owner = "Kioubit";
+    repo = "dn42_registry_wizard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wczsDKHcf/izEhJp9THL9yoEfZHTZ0FoVU4CTxmNuAY=";
+  };
+
+  cargoHash = "sha256-Op0xjblw3fB1boRaYoVH9O+c2Zodi/TtJ6sQSiz/rLo=";
+
+  postInstall = ''
+    mv $out/bin/{registry_wizard,dn42-registry-wizard}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Collection of tools to interact with DN42 registry data";
+    homepage = "https://github.com/Kioubit/dn42_registry_wizard";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "dn42-registry-wizard";
+  };
+})
