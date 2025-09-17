From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotip: init at 0.5.0
Date: Wed, 17 Sep 2025 21:58:30 +0000
Message-ID: <443880.patch.6c7a5931b7d0@nixpkgs.nixlore.dev>
In-Reply-To: <443880@nixpkgs.nixlore.dev>
References: <443880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443880/commits/6c7a5931b7d05570b4cc1831a1843dd7eecfc4a3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotip/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/go/gotip/package.nix

diff --git a/pkgs/by-name/go/gotip/package.nix b/pkgs/by-name/go/gotip/package.nix
new file mode 100644
index 000000000000..9b1356181f9d
--- /dev/null
+++ b/pkgs/by-name/go/gotip/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gotip";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "lusingander";
+    repo = "gotip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z5Xk+lTDAvkMOJAR6eIC6rg+CP9wv+CSANdgj+KmPjA=";
+  };
+
+  vendorHash = "sha256-AgyFhoyPyXN5ngTi8iKzbx0wOqlu64gFdrygPOFHZT4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Go test interactive picker";
+    homepage = "https://github.com/lusingander/gotip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "gotip";
+  };
+})
