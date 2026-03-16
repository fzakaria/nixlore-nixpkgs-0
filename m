From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu-plugin-file: 0.22.0 -> 0.28.0
Date: Mon, 16 Mar 2026 01:19:36 +0000
Message-ID: <500263.patch.9e86e2718ae5@nixpkgs.nixlore.dev>
In-Reply-To: <500263@nixpkgs.nixlore.dev>
References: <500263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500263/commits/9e86e2718ae5e90d5efa300506de3de62d6d7933
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/nu/nushell/plugins/default.nix   |  1 +
 .../nu/nushell/plugins/file/package.nix       | 35 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/file/package.nix

diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
index 6ae93796e060..2ae314ea90b8 100644
--- a/pkgs/by-name/nu/nushell/plugins/default.nix
+++ b/pkgs/by-name/nu/nushell/plugins/default.nix
@@ -7,6 +7,7 @@
 {
   bson = callPackage ./bson/package.nix { };
   dbus = callPackage ./dbus/package.nix { inherit dbus; };
+  file = callPackage ./file/package.nix { };
   desktop_notifications = callPackage ./desktop_notifications/package.nix { };
   formats = callPackage ./formats/package.nix { };
   gstat = callPackage ./gstat/package.nix { };
diff --git a/pkgs/by-name/nu/nushell/plugins/file/package.nix b/pkgs/by-name/nu/nushell/plugins/file/package.nix
new file mode 100644
index 000000000000..2db5ef7bac21
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/file/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_file";
+  version = "0.28.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fdncred";
+    repo = "nu_plugin_file";
+    rev = "cdb9f6de0ef32949d5e7f2945c4b2fd3f2f1a8b3";
+    hash = "sha256-2P8MzTWKC2lU0s8fRaK/z5tfBTgKLqmQG80NE7aylXU=";
+  };
+
+  cargoHash = "sha256-RO6EXkhciYyUbmHoJc2l2WX1XUR2IIbxfE0Y5e//t0Q=";
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Nushell plugin to inspect file formats using magic bytes";
+    mainProgram = "nu_plugin_file";
+    homepage = "https://github.com/fdncred/nu_plugin_file";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
