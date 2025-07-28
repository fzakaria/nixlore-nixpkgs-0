From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] probe-rs-tools: add probe-rs-udev-rules dependency
Date: Mon, 28 Jul 2025 13:14:10 +0000
Message-ID: <429085.patch.0481a2aeb8b4@nixpkgs.nixlore.dev>
In-Reply-To: <429085@nixpkgs.nixlore.dev>
References: <429085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429085/commits/0481a2aeb8b4f76a17b13b7e214a7ea1b0a2216a
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include udev rules automatically when installing probe-rs-tools to provide
out-of-the-box probe access for users without manual udev configuration.
This matches upstream documentation which requires these rules for proper
probe access on Linux systems.
---
 pkgs/by-name/pr/probe-rs-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/probe-rs-tools/package.nix b/pkgs/by-name/pr/probe-rs-tools/package.nix
index 25a9ad55f84f..3ac0195d92e9 100644
--- a/pkgs/by-name/pr/probe-rs-tools/package.nix
+++ b/pkgs/by-name/pr/probe-rs-tools/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libusb1,
   openssl,
+  probe-rs-udev-rules,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,6 +34,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     libusb1
     openssl
+    probe-rs-udev-rules
   ];
 
   checkFlags = [
