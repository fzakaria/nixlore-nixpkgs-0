From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij-unwrapped: make web server optional
Date: Fri, 14 Aug 2026 21:30:52 +0000
Message-ID: <552794.patch.45b29785f2ba@nixpkgs.nixlore.dev>
In-Reply-To: <552794@nixpkgs.nixlore.dev>
References: <552794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552794/commits/45b29785f2baeafe68f99265c46912414c4aee61
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some users would prefer to have zellij compiled without the web server.
Upstream releases include `zellij-no-web` builds for all targets.

Add a `withWebServer` argument to allow easily building zellij from
Nixpkgs without the web server.

This would allow users who desire zellij with the web server omitted to
use a simple overlay:
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ nix
final: prev: {
  zellij-unwrapped = (prev.zellij-unwrapped.override { withWebServer = false; });
}
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

or an override:
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ nix
zellij-no-web = (
  pkgs.zellij.override {
    zellij-unwrapped = (pkgs.zellij-unwrapped.override { withWebServer = false; });
  }
);
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

without needing to make deeper modifications to the package.

Related-to: https://github.com/NixOS/nixpkgs/issues/436559
---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index c3db4830ff1e..2cf1815919ab 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -11,6 +11,7 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
+  withWebServer ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,6 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace Cargo.toml \
       --replace-fail ', "vendored_curl"' ""
+  ''
+  + lib.optionalString (!withWebServer) ''
+    substituteInPlace Cargo.toml \
+      --replace-fail ', "web_server_capability"' ""
   '';
 
   cargoHash = "sha256-966FpfSsF9I10SrYe3+YNsfM2kLLv+gd0/Aw8vLp4Lk=";
