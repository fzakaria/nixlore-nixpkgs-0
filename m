From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nexttrace: add versionCheckHook
Date: Sat, 14 Nov 2026 08:23:25 +0000
Message-ID: <588014.patch.3aed77aa12e6@nixpkgs.nixlore.dev>
In-Reply-To: <588014@nixpkgs.nixlore.dev>
References: <588014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588014/commits/3aed77aa12e692459d39710076ffebae4535a0b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexttrace/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
index 5499305e3062..defff9781782 100644
--- a/pkgs/by-name/ne/nexttrace/package.nix
+++ b/pkgs/by-name/ne/nexttrace/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   libpcap,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +21,8 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [ libpcap ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   doCheck = false; # Tests require a network connection.
 
   ldflags = [
@@ -31,6 +34,8 @@ buildGoModule (finalAttrs: {
     mv $out/bin/NTrace-core $out/bin/nexttrace
   '';
 
+  doInstallCheck = true;
+
   meta = {
     description = "Open source visual route tracking CLI tool";
     homepage = "https://www.nxtrace.org/";
