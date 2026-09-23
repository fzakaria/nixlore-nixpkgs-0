From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcd: init at 1.19.1
Date: Wed, 23 Sep 2026 12:37:11 +0000
Message-ID: <566179.patch.b59d2d85a52c@nixpkgs.nixlore.dev>
In-Reply-To: <566179@nixpkgs.nixlore.dev>
References: <566179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566179/commits/b59d2d85a52cacfbc49f420149bd3b2e4a91edc0
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcd/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/kc/kcd/package.nix

diff --git a/pkgs/by-name/kc/kcd/package.nix b/pkgs/by-name/kc/kcd/package.nix
new file mode 100644
index 000000000000..e4e4c410cbf4
--- /dev/null
+++ b/pkgs/by-name/kc/kcd/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  versionCheckHook,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kcd";
+  version = "1.19.1";
+
+  src = fetchFromGitHub {
+    owner = "bethropolis";
+    repo = "kcd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/bwpPWnSYN3VOeNGRYVKmKY/wHctwA23pI6eOhElSCI=";
+  };
+
+  vendorHash = "sha256-/rT2aUVw0AG5oSMq/nTaybsvMUd+bPLMPJR2J1dltic=";
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Headless KDE Connect Daemon";
+    homepage = "https://github.com/bethropolis/kcd";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      leiserfg
+    ];
+  };
+  __structuredAttrs = true;
+})
