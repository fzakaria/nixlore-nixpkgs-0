From: "Mateusz Kubica" <mateusz.kubica@wavephotonics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] siomon: init at 0.2.2
Date: Wed, 18 Mar 2026 14:22:32 +0000
Message-ID: <501034.patch.e562942c1b97@nixpkgs.nixlore.dev>
In-Reply-To: <501034@nixpkgs.nixlore.dev>
References: <501034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501034/commits/e562942c1b97b881df1d293898d311f8620116f3
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siomon/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/si/siomon/package.nix

diff --git a/pkgs/by-name/si/siomon/package.nix b/pkgs/by-name/si/siomon/package.nix
new file mode 100644
index 000000000000..b63657b84b40
--- /dev/null
+++ b/pkgs/by-name/si/siomon/package.nix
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
+  pname = "siomon";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "level1techs";
+    repo = "siomon";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ox4J2YKTN2Hf51+gyl6TKiS/6HIMbgplwv73tVAHFd0=";
+  };
+
+  cargoHash = "sha256-PC8G/FQjIwdyUBtG6DBon/4ZseihrBUZ/L65Agh6hhY=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hardware information and real-time sensor monitoring tool for Linux";
+    homepage = "https://github.com/level1techs/siomon";
+    changelog = "https://github.com/level1techs/siomon/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sheevy ];
+    mainProgram = "sio";
+  };
+})
