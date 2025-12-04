From: "Kevin Gimbel" <kevin@gimbel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mktoc: init at 4.0.0
Date: Thu, 04 Dec 2025 10:23:34 +0000
Message-ID: <467797.patch.05daa053c329@nixpkgs.nixlore.dev>
In-Reply-To: <467797@nixpkgs.nixlore.dev>
References: <467797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467797/commits/05daa053c329bbc6682e075519c4ee1ca80eaf19
X-GitHub-Login: KevinGimbel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
