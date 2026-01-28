From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nushellPlugins.bson: init at 26.1100.0
Date: Wed, 28 Jan 2026 19:48:58 +0000
Message-ID: <484835.patch.35858424d215@nixpkgs.nixlore.dev>
In-Reply-To: <484835@nixpkgs.nixlore.dev>
References: <484835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484835/commits/35858424d215aae1bee6254d1ed24574f2cf329f
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/bson.nix    | 31 +++++++++++++++++++++++++
 pkgs/shells/nushell/plugins/default.nix |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/bson.nix

diff --git a/pkgs/shells/nushell/plugins/bson.nix b/pkgs/shells/nushell/plugins/bson.nix
new file mode 100644
index 000000000000..385800a541db
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/bson.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_bson";
+  version = "26.1100.0";
+
+  src = fetchFromGitHub {
+    owner = "Kissaki";
+    repo = "nu_plugin_bson";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3Uu2YF5fnNvRP4+9GpLYjzZt7lg0kCbBl4bk4l5rEuY=";
+  };
+
+  cargoHash = "sha256-IjpuO2w6LHiE6eZ1nW3R2XSgC5rv9c1W2dEgcp49i+s=";
+
+  passthru.update-script = nix-update-script { };
+
+  meta = {
+    description = " Nushell plugin for BSON (Binary JSON) format `from bson` and `to bson`";
+    homepage = "https://github.com/Kissaki/nu_plugin_bson";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "nu_plugin_bson";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index b8424c75b3bf..c150795d93ad 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -56,6 +56,7 @@ lib.makeScope newScope (
           inherit dbus;
         };
         skim = callPackage ./skim.nix { };
+        bson = callPackage ./bson.nix { };
         semver = callPackage ./semver.nix { };
         hcl = callPackage ./hcl.nix { };
         desktop_notifications = callPackage ./desktop_notifications.nix { };
