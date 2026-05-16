From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scrot: add versionCheckHook
Date: Sat, 16 May 2026 08:53:39 +0000
Message-ID: <520768.patch.feaebf6fc19f@nixpkgs.nixlore.dev>
In-Reply-To: <520768@nixpkgs.nixlore.dev>
References: <520768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520768/commits/feaebf6fc19fa86b36a956709b22599b347c589d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sc/scrot/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index a6edebf62222..3fe8b7640927 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -12,6 +12,7 @@
   libxinerama,
   pkg-config,
   libbsd,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     libbsd
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/resurrecting-open-source-projects/scrot";
     description = "Command-line screen capture utility";
