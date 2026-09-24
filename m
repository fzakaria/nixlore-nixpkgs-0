From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] navidromePlugins.lyrics-plugin: init at 8.1.0
Date: Thu, 24 Sep 2026 13:38:08 +0000
Message-ID: <566514.patch.0997ecf4b698@nixpkgs.nixlore.dev>
In-Reply-To: <566514@nixpkgs.nixlore.dev>
References: <566514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566514/commits/0997ecf4b698aedb7e58f75bd7d8fb3374b95a7e
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87900bbdf205245a44ab70371a09c845c49385de)
---
 nixos/tests/navidrome.nix                     |  3 ++
 pkgs/by-name/na/navidrome/plugins/README.md   |  5 ++
 .../navidrome/plugins/build-rust-plugin.nix   | 51 +++++++++++++++++++
 .../plugins/lyrics-plugin/package.nix         | 28 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
 create mode 100644 pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix

diff --git a/nixos/tests/navidrome.nix b/nixos/tests/navidrome.nix
index 133ad83fa213..b2045ee82456 100644
--- a/nixos/tests/navidrome.nix
+++ b/nixos/tests/navidrome.nix
@@ -8,9 +8,12 @@
       services.navidrome = {
         enable = true;
         plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [
+          # basic go plugin
           listenbrainz-daily-playlist
           # uses bundleName instead of pname
           apple-music
+          # rust plugin
+          lyrics-plugin
         ];
         settings = {
           # Disables all external network connections
diff --git a/pkgs/by-name/na/navidrome/plugins/README.md b/pkgs/by-name/na/navidrome/plugins/README.md
index 9928ad3771d9..c418582112e2 100644
--- a/pkgs/by-name/na/navidrome/plugins/README.md
+++ b/pkgs/by-name/na/navidrome/plugins/README.md
@@ -24,3 +24,8 @@ makes the documentation of a particular plugin easier to follow.
 
 This builder uses the standard `buildGoModule` under the hood (from within the
 wasi arch's `callPackage`).
+
+### `buildNavidromeRustPlugin`
+
+This builder uses the standard `buildRustPackage` under the hood (from within the
+wasi arch's `callPackage`).
diff --git a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
new file mode 100644
index 000000000000..b7eea3022d00
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
@@ -0,0 +1,51 @@
+{
+  rustPlatform,
+  lib,
+  lld,
+  zip,
+  navidrome,
+  navidromePluginInstallHook,
+}:
+lib.extendMkDerivation {
+  constructDrv = rustPlatform.buildRustPackage;
+
+  excludeDrvArgNames = [
+    "meta"
+    "passthru"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      src,
+      cargoHash,
+      meta,
+      env ? { },
+      passthru ? { },
+      ...
+    }@args:
+    {
+      __structuredAttrs = true;
+      nativeBuildInputs = [
+        lld
+        navidromePluginInstallHook
+      ];
+
+      env = {
+        RUSTFLAGS = "-C linker=wasm-ld";
+      }
+      // env;
+
+      passthru = {
+        isNavidromePlugin = true;
+      }
+      // passthru;
+
+      meta = meta // {
+        platforms = lib.platforms.wasi;
+        maintainers = navidrome.meta.maintainers ++ meta.maintainers or [ ];
+      };
+    };
+}
diff --git a/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix b/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
new file mode 100644
index 000000000000..f274ed3130ad
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNavidromeRustPlugin,
+}:
+
+buildNavidromeRustPlugin (finalAttrs: {
+  pname = "lyrics-plugin";
+  bundleName = "nd-lyrics";
+  version = "8.1.0";
+
+  src = fetchFromGitHub {
+    owner = "J0R6IT0";
+    repo = "navidrome-lyrics-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VSy8W1kkAIk+xidd7fCMmhlvnadF7vXOPRtPNNMXu3s=";
+  };
+
+  cargoHash = "sha256-TWI0u0oXj4/OdsXut2HXitGt0UmBcUUfOfhR1pkgW54=";
+
+  meta = {
+    changelog = "https://github.com/J0R6IT0/navidrome-lyrics-plugin/releases/tag/v${finalAttrs.version}";
+    description = "Fetches lyrics from various sources";
+    homepage = "https://github.com/J0R6IT0/navidrome-lyrics-plugin";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83ed402fd09d..4a00a0a11728 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2530,6 +2530,8 @@ with pkgs;
 
   buildNavidromeGoPlugin = callPackage ../by-name/na/navidrome/plugins/build-go-plugin.nix { };
 
+  buildNavidromeRustPlugin = callPackage ../by-name/na/navidrome/plugins/build-rust-plugin.nix { };
+
   navidromePlugins = recurseIntoAttrs (
     lib.makeExtensible (
       self:
