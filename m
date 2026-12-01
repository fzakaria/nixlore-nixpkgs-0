From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] octavePackages.strings: unbreak on darwin
Date: Tue, 01 Dec 2026 09:22:03 +0000
Message-ID: <596030.patch.5cfd048d03dc@nixpkgs.nixlore.dev>
In-Reply-To: <596030@nixpkgs.nixlore.dev>
References: <596030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596030/commits/5cfd048d03dc590bf120e268614ba25db9a616c7
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/octave-modules/strings/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/octave-modules/strings/default.nix b/pkgs/development/octave-modules/strings/default.nix
index 13010baddc74..ab6039f248a1 100644
--- a/pkgs/development/octave-modules/strings/default.nix
+++ b/pkgs/development/octave-modules/strings/default.nix
@@ -1,6 +1,5 @@
 {
   buildOctavePackage,
-  stdenv,
   lib,
   fetchFromGitHub,
   pkg-config,
@@ -59,7 +58,5 @@ buildOctavePackage rec {
     ];
     maintainers = with lib.maintainers; [ ravenjoad ];
     description = "Additional functions for manipulation and analysis of strings";
-    # Some pcre symbols claimed to be missing
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
