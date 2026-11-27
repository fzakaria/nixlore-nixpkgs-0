From: "user" <17591696+sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimalender: init at 1.0.1
Date: Fri, 27 Nov 2026 18:23:36 +0000
Message-ID: <594293.patch.fc1cc05bb8f4@nixpkgs.nixlore.dev>
In-Reply-To: <594293@nixpkgs.nixlore.dev>
References: <594293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594293/commits/fc1cc05bb8f4064f9a88729eddd1855d8328b394
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimalender/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/vi/vimalender/package.nix

diff --git a/pkgs/by-name/vi/vimalender/package.nix b/pkgs/by-name/vi/vimalender/package.nix
new file mode 100644
index 000000000000..57b86f4093b2
--- /dev/null
+++ b/pkgs/by-name/vi/vimalender/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "vimalender";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Sadoaz";
+    repo = "vimalender";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6gg0M7zVe+b00ECstvetYBQfAF3SoS9H7cNrGJSU/bQ=";
+  };
+
+  vendorHash = "sha256-uwBJAqN4sIepiiJf9lCDumLqfKJEowQO2tOiSWD3Fig=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal calendar with vim keybindings";
+    homepage = "https://github.com/Sadoaz/vimalender";
+    changelog = "https://github.com/Sadoaz/vimalender/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "vimalender";
+    maintainers = with lib.maintainers; [ sand4rt ];
+  };
+})
