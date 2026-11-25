From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubiswitch: 0.18 -> 0.19
Date: Wed, 25 Nov 2026 09:10:52 +0000
Message-ID: <592947.patch.68bb0c7ef3a3@nixpkgs.nixlore.dev>
In-Reply-To: <592947@nixpkgs.nixlore.dev>
References: <592947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592947/commits/68bb0c7ef3a34318255e4cb0901f43bec833446e
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallotron/yubiswitch/compare/v0.18...v0.19

Changelog: https://github.com/pallotron/yubiswitch/releases/tag/v0.19
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/yu/yubiswitch/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yu/yubiswitch/package.nix b/pkgs/by-name/yu/yubiswitch/package.nix
index 353ae10d06d0..21260c4da09b 100644
--- a/pkgs/by-name/yu/yubiswitch/package.nix
+++ b/pkgs/by-name/yu/yubiswitch/package.nix
@@ -7,17 +7,20 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "yubiswitch";
-  version = "0.18";
+  version = "0.19";
 
   src = fetchurl {
     url = "https://github.com/pallotron/yubiswitch/releases/download/v${finalAttrs.version}/yubiswitch_${finalAttrs.version}.dmg";
-    hash = "sha256-ee7l8jj1pJdj+SjMNWcLfHV//G0FG9bdBkNcxUh8Zuk=";
+    hash = "sha256-l010gbOI/nmwPx7qLDn0Wi90BRt3SkiaAOL+AMnfGzE=";
   };
 
   sourceRoot = ".";
 
   nativeBuildInputs = [ _7zz ];
 
+  # Fixup phases modify the binary and invalidate the code signature.
+  dontFixup = true;
+
   installPhase = ''
     runHook preInstall
 
