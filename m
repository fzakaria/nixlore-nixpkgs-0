From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpak: init at 2.12.7
Date: Sat, 22 Aug 2026 21:27:44 +0000
Message-ID: <555514.patch.a05a2974828c@nixpkgs.nixlore.dev>
In-Reply-To: <555514@nixpkgs.nixlore.dev>
References: <555514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555514/commits/a05a2974828cc27b347dec65449037acd0b44d47
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A portable, low-overhead application format and rootless container sandbox for Linux.

https://cpak.it

https://github.com/Containerpak/cpak/releases/tag/v2.12.7

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/cp/cpak/package.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpak/package.nix

diff --git a/pkgs/by-name/cp/cpak/package.nix b/pkgs/by-name/cp/cpak/package.nix
new file mode 100644
index 000000000000..8d68dd6c5638
--- /dev/null
+++ b/pkgs/by-name/cp/cpak/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cpak";
+  version = "2.12.7";
+
+  src = fetchFromGitHub {
+    owner = "Containerpak";
+    repo = "cpak";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bISKyH1+Yr1EBzZYIK0xpe0jmBiWtCnByz4Ng01QJCI=";
+  };
+
+  vendorHash = "sha256-cgqb2AY06Ru+JJIK7vyaLSPyjJqiLvNytvSQCgDOASc=";
+
+  subPackages = [
+    "."
+    "cmd/cpak-storaged"
+    "cmd/cpak-sign"
+  ];
+
+  tags = [ "cpak_ui_builtin" ];
+
+  __structuredAttrs = true;
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.selfUpdateMode=disabled"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Decentralized, portable, low-overhead containerized application format for Linux";
+    homepage = "https://cpak.it";
+    changelog = "https://github.com/Containerpak/cpak/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "cpak";
+    platforms = lib.platforms.linux;
+  };
+})
