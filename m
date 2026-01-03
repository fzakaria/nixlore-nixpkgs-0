From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] probe-rs-tools: add udev rules
Date: Sat, 03 Jan 2026 23:16:33 +0000
Message-ID: <476735.patch.6ae9c13dfc51@nixpkgs.nixlore.dev>
In-Reply-To: <476735@nixpkgs.nixlore.dev>
References: <476735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476735/commits/6ae9c13dfc51aee20c26e8ecd91fbd5b2630f433
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Martens <7845120+newAM@users.noreply.github.com>
---
 pkgs/by-name/pr/probe-rs-tools/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/pr/probe-rs-tools/package.nix b/pkgs/by-name/pr/probe-rs-tools/package.nix
index 5f4f74aabfde..1f8dd8d91846 100644
--- a/pkgs/by-name/pr/probe-rs-tools/package.nix
+++ b/pkgs/by-name/pr/probe-rs-tools/package.nix
@@ -2,12 +2,20 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchurl,
   cmake,
   pkg-config,
   libusb1,
   openssl,
 }:
 
+let
+  # udev rules are in another unversioned repo
+  udevRules = fetchurl {
+    url = "https://raw.githubusercontent.com/probe-rs/webpage/054a0b16831593091a8a5624d0e2305573e860ee/public/files/69-probe-rs.rules";
+    hash = "sha256-yjxld5ebm2jpfyzkw+vngBfHu5Nfh2ioLUKQQDY4KYo=";
+  };
+in
 rustPlatform.buildRustPackage rec {
   pname = "probe-rs-tools";
   version = "0.30.0";
@@ -35,6 +43,10 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
+  postInstall = ''
+    install -D -m 444 ${udevRules} $out/etc/udev/rules.d/69-probe-rs.rules
+  '';
+
   checkFlags = [
     # require a physical probe
     "--skip=cmd::dap_server::server::debugger::test::attach_request"
