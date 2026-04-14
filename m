From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: avoid deprecated hostPlatform default
Date: Tue, 14 Apr 2026 18:25:49 +0000
Message-ID: <510049.patch.095f7867e02d@nixpkgs.nixlore.dev>
In-Reply-To: <510049@nixpkgs.nixlore.dev>
References: <510049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510049/commits/095f7867e02dcd51b6a3696791cec57997ca51ae
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluate Flutter host artifacts through stdenv.hostPlatform directly instead of using a deprecated hostPlatform default argument.

This warning is easy to hit through pkgs.localsend evaluation:

evaluation warning: 'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'
---
 pkgs/development/compilers/flutter/host-artifacts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/host-artifacts.nix b/pkgs/development/compilers/flutter/host-artifacts.nix
index 444e5cabd764..cc584d08ee00 100644
--- a/pkgs/development/compilers/flutter/host-artifacts.nix
+++ b/pkgs/development/compilers/flutter/host-artifacts.nix
@@ -7,11 +7,11 @@
   useNixpkgsEngine,
   engines,
   fetchurl,
-  hostPlatform ? stdenv.hostPlatform,
   supportedTargetFlutterPlatforms,
 }:
 
 let
+  hostPlatform = stdenv.hostPlatform;
   hostConstants = constants.makeConstants hostPlatform;
 
   engineBaseUrl = "https://storage.googleapis.com/flutter_infra_release/flutter/${engineVersion}/";
