From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yadb: init at 0.3.4
Date: Fri, 07 Nov 2025 21:01:52 +0000
Message-ID: <459568.patch.a3ca620b368a@nixpkgs.nixlore.dev>
In-Reply-To: <459568@nixpkgs.nixlore.dev>
References: <459568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459568/commits/a3ca620b368a48d2e08c65ba8cd62814d8c6ddef
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadb/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yadb/package.nix

diff --git a/pkgs/by-name/ya/yadb/package.nix b/pkgs/by-name/ya/yadb/package.nix
new file mode 100644
index 000000000000..472915bd964d
--- /dev/null
+++ b/pkgs/by-name/ya/yadb/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yadb";
+  version = "0.3.4";
+  src = fetchFromGitHub {
+    owner = "izya4ka";
+    repo = "yadb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kIqVPzYvmj9JXQ06GRkS1sxJJ6DTex6BPK6JK9oMmhI=";
+  };
+  cargoHash = "sha256-HlXZkmdgglSvmzCUIeUYCj/sc15OBOzio3V7fU4Uk9s=";
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    changelog = "https://github.com/izya4ka/yadb/releases/tag/v${finalAttrs.version}";
+    description = "Directory brute-forcing tool written in Rust, inspired by gobuster";
+    homepage = "https://github.com/izya4ka/yadb";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "yadb-cli";
+    maintainers = with lib.maintainers; [ linuxmobile ];
+    platforms = lib.platforms.linux;
+  };
+})
