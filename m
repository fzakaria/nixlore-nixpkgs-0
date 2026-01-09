From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cwe-client-cli: drop
Date: Fri, 09 Jan 2026 15:52:21 +0000
Message-ID: <478449.patch.927905c60a55@nixpkgs.nixlore.dev>
In-Reply-To: <478449@nixpkgs.nixlore.dev>
References: <478449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478449/commits/927905c60a55b2470404c055474d2728dcf4147b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project has no clear licensing information.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/cw/cwe-client-cli/package.nix | 36 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/cw/cwe-client-cli/package.nix

diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
deleted file mode 100644
index a9f12ce76e4c..000000000000
--- a/pkgs/by-name/cw/cwe-client-cli/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  glib,
-  dbus,
-  openssl_3,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "cwe-client-cli";
-  version = "0.3.3";
-  src = fetchFromGitHub {
-    owner = "NotBalds";
-    repo = "cwe-client-cli";
-    rev = "v${version}";
-    hash = "sha256-3ehzERWV0/hV0Suy9LtCcp+xmaD13Chgu4a0gPT7cHs=";
-  };
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glib
-    dbus
-    openssl_3
-  ];
-
-  cargoHash = "sha256-ml6anuAJru2zVIHNf/z4gdQjplRrXL4FO44cxfaDRns=";
-
-  meta = {
-    description = "Simple command line client for CWE";
-    homepage = "https://github.com/NotBalds/cwe-client-cli";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tbwanderer ];
-    mainProgram = "cwe-client-cli";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4f5aad043eb..72b497c821c9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -512,6 +512,7 @@ mapAliases {
   curl-impersonate-chrome = warnAlias "curl-impersonate-chrome has been renamed to curl-impersonate" curl-impersonate; # Added 2025-11-02
   curl-impersonate-ff = throw "curl-impersonate-ff has been removed because it is unmaintained upstream and has vulnerable dependencies. Use curl-impersonate instead."; # Added 2025-11-02
   curlHTTP3 = warnAlias "'curlHTTP3' has been removed, as 'curl' now has HTTP/3 support enabled by default" curl; # Added 2025-08-22
+  cwe-client-cli = throw "cwe-client-cli has been removed because it is archived and has unclear licensing"; # Added 2026-01-10
   cyber = throw "cyber has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   dale = throw "dale has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   daq = throw "'daq' has been removed as it is unmaintained and broken. Snort2 has also been removed, which depended on this"; # Added 2025-05-21
