From: "Kevin Gimbel" <kevin@gimbel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mktoc: init at 4.0.0
Date: Fri, 05 Dec 2025 15:01:17 +0000
Message-ID: <468142.patch.178033adac42@nixpkgs.nixlore.dev>
In-Reply-To: <468142@nixpkgs.nixlore.dev>
References: <468142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468142/commits/178033adac42c50f75f761f0e4f1b53b82ee1708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05daa053c329bbc6682e075519c4ee1ca80eaf19)
---
 pkgs/by-name/mk/mktoc/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/mk/mktoc/package.nix

diff --git a/pkgs/by-name/mk/mktoc/package.nix b/pkgs/by-name/mk/mktoc/package.nix
new file mode 100644
index 000000000000..02d1148dec00
--- /dev/null
+++ b/pkgs/by-name/mk/mktoc/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mktoc";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "KevinGimbel";
+    repo = "mktoc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Pq4o0t0cUrkXff+qSU5mlDo5A0nhFBuFk3Xz10AWDeo=";
+  };
+
+  cargoHash = "sha256-SdwNXstW61Yvp1V72nxl+9dijGJwyrdPYZo+q0UGYGg=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Markdown Table of Content generator";
+    homepage = "https://github.com/KevinGimbel/mktoc";
+    license = lib.licenses.mit;
+    mainProgram = "mktoc";
+    maintainers = with lib.maintainers; [ kevingimbel ];
+  };
+})
