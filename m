From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij-unwrapped: make web server optional
Date: Tue, 08 Sep 2026 08:25:46 +0000
Message-ID: <561188.patch.bb50960d5f90@nixpkgs.nixlore.dev>
In-Reply-To: <561188@nixpkgs.nixlore.dev>
References: <561188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561188/commits/bb50960d5f90c4cfb7c62bedad14642dad0661b9
X-GitHub-Login: nixpkgs-ci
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
(cherry picked from commit 45b29785f2baeafe68f99265c46912414c4aee61)
---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index c0331f24ac59..1b822c052ef2 100644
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
