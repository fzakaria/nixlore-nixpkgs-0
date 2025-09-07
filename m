From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yggdrasil-keygen: init at 0.3.0
Date: Sun, 07 Sep 2025 12:07:46 +0000
Message-ID: <440910.patch.3e26aa5d7f51@nixpkgs.nixlore.dev>
In-Reply-To: <440910@nixpkgs.nixlore.dev>
References: <440910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440910/commits/3e26aa5d7f51c55ee4fbafa6967bd13d05f643f4
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggdrasil-keygen/package.nix | 31 ++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/yg/yggdrasil-keygen/package.nix

diff --git a/pkgs/by-name/yg/yggdrasil-keygen/package.nix b/pkgs/by-name/yg/yggdrasil-keygen/package.nix
new file mode 100644
index 000000000000..7f59921d1766
--- /dev/null
+++ b/pkgs/by-name/yg/yggdrasil-keygen/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "yggdrasil-keygen";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "jcgruenhage";
+    repo = "yggdrasil-keygen";
+    rev = "v${version}";
+    hash = "sha256-ejiE1/19vJcHvgW3zh7IV6AXDQvAvc4o1EVrUYrMrZY=";
+  };
+
+  cargoHash = "sha256-PKhKdSX/7Frrh5+6Wpr03fzBN2A2lDCvL63igoTlXYI=";
+
+  meta = {
+    description = "A small executable to generate yggdrasil keys";
+    homepage = "https://github.com/jcgruenhage/yggdrasil-keygen";
+    changelog = "https://github.com/jcgruenhage/yggdrasil-keygen/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      pinpox
+      flokli
+    ];
+    mainProgram = "yggdrasil-keygen";
+  };
+}
