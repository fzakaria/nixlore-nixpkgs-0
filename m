From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govee2mqtt: 2024.01.24-ea3cd430 -> 2025.11.25-60a39bcc
Date: Mon, 01 Dec 2025 15:59:28 +0000
Message-ID: <466863.patch.49dee1009320@nixpkgs.nixlore.dev>
In-Reply-To: <466863@nixpkgs.nixlore.dev>
References: <466863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466863/commits/49dee10093207ddd91977dc83eafd36924ea73a1
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wez/govee2mqtt/blob/2025.11.25-60a39bcc/addon/CHANGELOG.md
---
 .../go/govee2mqtt/dont-vendor-openssl.diff    | 19 ++++++------
 pkgs/by-name/go/govee2mqtt/package.nix        | 29 +++++++------------
 2 files changed, 19 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/go/govee2mqtt/dont-vendor-openssl.diff b/pkgs/by-name/go/govee2mqtt/dont-vendor-openssl.diff
index fb290f11eccd..b7f9687acdb5 100644
--- a/pkgs/by-name/go/govee2mqtt/dont-vendor-openssl.diff
+++ b/pkgs/by-name/go/govee2mqtt/dont-vendor-openssl.diff
@@ -1,24 +1,24 @@
 diff --git a/Cargo.lock b/Cargo.lock
-index 303f6f8..952a7ff 100644
+index 76cb503..19245e0 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -1373,15 +1373,6 @@ version = "0.1.5"
+@@ -1496,15 +1496,6 @@ version = "0.1.6"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "ff011a302c396a5197692431fc1948019154afc178baf7d8e37367442a4601cf"
+ checksum = "d05e27ee213611ffe7d6348b942e8f942b37114c00cc03cec254295a4a17852e"
  
 -[[package]]
 -name = "openssl-src"
--version = "300.2.1+3.2.0"
+-version = "300.5.4+3.5.4"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "3fe476c29791a5ca0d1273c697e96085bbabbbea2ef7afd5617e78a4b40332d3"
+-checksum = "a507b3792995dae9b0df8a1c1e3771e8418b7c2d9f0baeba32e6fe8b06c7cb72"
 -dependencies = [
 - "cc",
 -]
 -
  [[package]]
  name = "openssl-sys"
- version = "0.9.98"
-@@ -1390,7 +1381,6 @@ checksum = "c1665caf8ab2dc9aef43d1c0023bd904633a6a05cb30b0ad59bec2ae986e57a7"
+ version = "0.9.111"
+@@ -1513,7 +1504,6 @@ checksum = "82cab2d520aa75e3c58898289429321eb788c3106963d0dc886ec7a5f4adc321"
  dependencies = [
   "cc",
   "libc",
@@ -27,15 +27,14 @@ index 303f6f8..952a7ff 100644
   "vcpkg",
  ]
 diff --git a/Cargo.toml b/Cargo.toml
-index a4cf25c..42fde6d 100644
+index 290b9fb..3b04346 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -44,7 +44,7 @@ parking_lot = "0.12.1"
+@@ -44,7 +44,6 @@ parking_lot = "0.12.1"
  
  [dependencies.mosquitto-rs]
  version="0.11.1"
 -features = ["vendored-openssl"]
-+features = ["router"]
  #path = "../mosquitto-rs/mosquitto-rs"
  
  [dev-dependencies]
diff --git a/pkgs/by-name/go/govee2mqtt/package.nix b/pkgs/by-name/go/govee2mqtt/package.nix
index cc455f27844e..8246ae72df31 100644
--- a/pkgs/by-name/go/govee2mqtt/package.nix
+++ b/pkgs/by-name/go/govee2mqtt/package.nix
@@ -2,40 +2,31 @@
   rustPlatform,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   openssl,
   pkg-config,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "govee2mqtt";
-  version = "2024.01.24-ea3cd430";
+  version = "2025.11.25-60a39bcc";
 
   src = fetchFromGitHub {
     owner = "wez";
     repo = "govee2mqtt";
-    rev = version;
-    hash = "sha256-iGOj0a4+wLd8QlM1tr+NYfd2tuwgHV+u5dt0zf+WscY=";
+    tag = finalAttrs.version;
+    hash = "sha256-8N/qQHJvVKWdlPQDbLskGw9le0L7yzTwxwz1w4cFu5g=";
   };
 
   cargoPatches = [
     ./dont-vendor-openssl.diff
   ];
 
-  patches = [
-    # update test fixtures https://github.com/wez/govee2mqtt/pull/120
-    (fetchpatch {
-      url = "https://github.com/wez/govee2mqtt/commit/0c2dc3e1cc1ccd44ddf98ead34e081ac4b4335f1.patch";
-      hash = "sha256-0TNYyvRRcMkE9FYPcVoKburejhAn/cVYM3eaobS4nx8=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace src/service/http.rs \
       --replace '"assets"' '"${placeholder "out"}/share/govee2mqtt/assets"'
   '';
 
-  cargoHash = "sha256-RJqAhAhrMHLunJwTtvUIBNO45xUWY251KXyX0RLruwk=";
+  cargoHash = "sha256-rs3wfvotR2p7jC6dn+JkTLJxVBtQR/IWgM9KmoYSelA=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -46,12 +37,12 @@ rustPlatform.buildRustPackage rec {
     cp -r assets $out/share/govee2mqtt/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Connect Govee lights and devices to Home Assistant";
     homepage = "https://github.com/wez/govee2mqtt";
-    changelog = "https://github.com/wez/govee2mqtt/blob/${src.rev}/addon/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ SuperSandro2000 ];
+    changelog = "https://github.com/wez/govee2mqtt/blob/${finalAttrs.version}/addon/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
     mainProgram = "govee";
   };
-}
+})
