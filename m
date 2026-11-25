From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigdoc: drop
Date: Wed, 25 Nov 2026 19:58:00 +0000
Message-ID: <593255.patch.b8b24073ef0c@nixpkgs.nixlore.dev>
In-Reply-To: <593255@nixpkgs.nixlore.dev>
References: <593255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593255/commits/b8b24073ef0c5ca2b2fcfca9df5715d42c637080
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drop zigdoc as I don't use it anymore and am the only maintainer
---
 pkgs/by-name/zi/zigdoc/package.nix | 37 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/zi/zigdoc/package.nix

diff --git a/pkgs/by-name/zi/zigdoc/package.nix b/pkgs/by-name/zi/zigdoc/package.nix
deleted file mode 100644
index 52bb35b5948d..000000000000
--- a/pkgs/by-name/zi/zigdoc/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  zig_0_16,
-}:
-
-let
-  zig = zig_0_16;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zigdoc";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "rockorager";
-    repo = "zigdoc";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-OC84SxB0N+QbyXGAfdHDSWde16IwdCkIPbU699wnvY0=";
-  };
-
-  nativeBuildInputs = [ zig.hook ];
-
-  strictDeps = true;
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://github.com/rockorager/zigdoc";
-    description = "CLI tool to view documentation for zig library symbols";
-    changelog = "https://github.com/rockorager/zigdoc/releases";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ddogfoodd ];
-    mainProgram = "zigdoc";
-    inherit (zig.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 199fa1718531..9ef709eb301d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3393,6 +3393,7 @@ mapAliases {
   zig_0_13 = throw "zig 0.13 has been removed, upgrade to a newer version instead"; # Added 2026-11-18
   zigbee2mqtt_1 = throw "Zigbee2MQTT 1.x has been removed, upgrade to the unversioned attribute."; # Added 2025-08-11
   zigbee2mqtt_2 = zigbee2mqtt; # Added 2025-08-11
+  zigdoc = throw "'zigdoc' has been removed, because it had no nixpkgs maintainers."; # Added 2026-11-25
   zinc = throw "'zinc' has been renamed to/replaced by 'zincsearch'"; # Converted to throw 2025-10-27
   zint = throw "'zint' has been renamed to/replaced by 'zint-qt'"; # Converted to throw 2025-10-27
   zkfuse = throw "'zkfuse' has been removed as it was unmaintained"; # Added 2026-07-20
