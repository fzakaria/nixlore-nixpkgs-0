From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock: enable strictDeps, structuredAttrs, add versionCheckHook
Date: Sat, 16 May 2026 08:36:44 +0000
Message-ID: <520759.patch.d4664f1234f9@nixpkgs.nixlore.dev>
In-Reply-To: <520759@nixpkgs.nixlore.dev>
References: <520759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520759/commits/d4664f1234f9b93732017d569fa74afb99f9f7d8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/i3/i3lock/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/i3/i3lock/package.nix b/pkgs/by-name/i3/i3lock/package.nix
index 7410e50fb306..3e7c8c6a3a14 100644
--- a/pkgs/by-name/i3/i3lock/package.nix
+++ b/pkgs/by-name/i3/i3lock/package.nix
@@ -16,6 +16,7 @@
   libxkbfile,
   libxcb-util,
   cairo,
+  versionCheckHook,
 }:
 let
   cairo' = cairo.override {
@@ -26,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "i3lock";
   version = "2.15";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "i3";
     repo = "i3lock";
@@ -53,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-util
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Simple screen locker like slock";
     longDescription = ''
