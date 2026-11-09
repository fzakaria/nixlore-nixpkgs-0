From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dufs: fix tests with system aws-lc
Date: Mon, 09 Nov 2026 21:59:11 +0000
Message-ID: <585725.patch.09a6be7bd178@nixpkgs.nixlore.dev>
In-Reply-To: <585725@nixpkgs.nixlore.dev>
References: <585725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585725/commits/09a6be7bd1789f122e3e9f1a20bc4306b12267bc
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests build reqwest, which pulls in aws-lc-sys. Since 44cddf92c432
("rustPlatform.cargoSetupHook: Force system libs") that needs the system
aws-lc, so add it and pkg-config to the check inputs.
---
 pkgs/by-name/du/dufs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/du/dufs/package.nix b/pkgs/by-name/du/dufs/package.nix
index a241bbe6c87e..2e9399e94d89 100644
--- a/pkgs/by-name/du/dufs/package.nix
+++ b/pkgs/by-name/du/dufs/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  aws-lc,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
   nixosTests,
   stdenv,
   cacert,
@@ -23,6 +25,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeCheckInputs = [ pkg-config ];
+  checkInputs = [ aws-lc ];
+
   __darwinAllowLocalNetworking = true;
 
   preCheck = ''
