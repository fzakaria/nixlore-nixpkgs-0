From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] sentry-cli: disable SwiftPM install phase
Date: Sun, 30 Aug 2026 03:43:24 +0000
Message-ID: <557896.patch.0333d2c6f732@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/0333d2c6f73276c19f0859cbddd063a57a1e3d49
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sentry-cli expects to rely on the install phase defined in its
`Makefile`.
---
 pkgs/by-name/se/sentry-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 52a9b1f73252..04ae9f6a8bb3 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # By default including `swiftpm` in `nativeBuildInputs` will take over `buildPhase`
   dontUseSwiftpmBuild = true;
   dontUseSwiftpmCheck = true;
+  dontUseSwiftpmInstall = true;
 
   __darwinAllowLocalNetworking = true;
 
