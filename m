From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nushellPlugins.semver: remove as deprecated
Date: Mon, 24 Aug 2026 09:38:24 +0000
Message-ID: <556007.patch.c132f4a0b426@nixpkgs.nixlore.dev>
In-Reply-To: <556007@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007/commits/c132f4a0b426b35534b355380a98e1bdca877738
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/default.nix   |  8 +++--
 .../nu/nushell/plugins/semver/package.nix     | 31 -------------------
 2 files changed, 6 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/plugins/semver/package.nix

diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
index 257486986b51..6ae93796e060 100644
--- a/pkgs/by-name/nu/nushell/plugins/default.nix
+++ b/pkgs/by-name/nu/nushell/plugins/default.nix
@@ -1,9 +1,11 @@
 {
+  lib,
+  config,
   callPackage,
   dbus,
 }:
 {
-  bson = callPackage ./bson/package.nix;
+  bson = callPackage ./bson/package.nix { };
   dbus = callPackage ./dbus/package.nix { inherit dbus; };
   desktop_notifications = callPackage ./desktop_notifications/package.nix { };
   formats = callPackage ./formats/package.nix { };
@@ -13,7 +15,9 @@
   net = callPackage ./net/package.nix { };
   polars = callPackage ./polars/package.nix { };
   query = callPackage ./query/package.nix { };
-  semver = callPackage ./semver/package.nix { };
   skim = callPackage ./skim/package.nix { };
   units = callPackage ./units/package.nix { };
 }
+// lib.optionalAttrs config.allowAliases {
+  semver = throw "nushellPlugins.semver is EOL as starting with 0.114.0, nushell natively supports semver values."; # Added 2026-08-27
+}
diff --git a/pkgs/by-name/nu/nushell/plugins/semver/package.nix b/pkgs/by-name/nu/nushell/plugins/semver/package.nix
deleted file mode 100644
index dbddc5a9d324..000000000000
--- a/pkgs/by-name/nu/nushell/plugins/semver/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "nu_plugin_semver";
-  version = "0.11.17";
-
-  src = fetchFromGitHub {
-    owner = "abusch";
-    repo = "nu_plugin_semver";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GJ3B7dENuSEZSkHV42plt7tsGLZPqqXCO3c/0ILZQ1Y=";
-  };
-
-  cargoHash = "sha256-U3wwXtvnHfbxfH5awVJbSI4OaVd/c/TsQHzaUljw99o=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nushell plugin to work with semver versions";
-    homepage = "https://github.com/abusch/nu_plugin_semver";
-    changelog = "https://github.com/abusch/nu_plugin_semver/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ koffydrop ];
-    mainProgram = "nu_plugin_semver";
-  };
-})
