From: "Emi Katagiri-Simpson" <emi@alchemi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] probe-rs-tools: Update udev rules
Date: Wed, 12 Aug 2026 18:33:30 +0000
Message-ID: <551996.patch.1082c1dc7b57@nixpkgs.nixlore.dev>
In-Reply-To: <551996@nixpkgs.nixlore.dev>
References: <551996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551996/commits/1082c1dc7b57634bc1d113ce3b7eabfd850eac49
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/probe-rs-tools/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pr/probe-rs-tools/package.nix b/pkgs/by-name/pr/probe-rs-tools/package.nix
index a5e71a60b8da..4667f5c0fc13 100644
--- a/pkgs/by-name/pr/probe-rs-tools/package.nix
+++ b/pkgs/by-name/pr/probe-rs-tools/package.nix
@@ -10,17 +10,16 @@
   openssl,
   stdenv,
 }:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "probe-rs-tools";
+  version = "0.32.0";
 
-let
   # udev rules are in another unversioned repo
   udevRules = fetchurl {
-    url = "https://raw.githubusercontent.com/probe-rs/webpage/054a0b16831593091a8a5624d0e2305573e860ee/public/files/69-probe-rs.rules";
-    hash = "sha256-yjxld5ebm2jpfyzkw+vngBfHu5Nfh2ioLUKQQDY4KYo=";
+    # Last updated 2026-08-10
+    url = "https://raw.githubusercontent.com/probe-rs/webpage/9cc4b7d0727cc1ad0b87d5999aa9cdbfd8021632/public/files/69-probe-rs.rules";
+    hash = "sha256-JvH56IOapIIaT1gD9XCd/mdgrha3VVNSjneVDdebnoI=";
   };
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "probe-rs-tools";
-  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "probe-rs";
@@ -47,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    install -D -m 444 ${udevRules} $out/etc/udev/rules.d/69-probe-rs.rules
+    install -D -m 444 $udevRules $out/etc/udev/rules.d/69-probe-rs.rules
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd probe-rs \
