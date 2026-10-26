From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openttd-ttf: enable strictDeps, enable structuredAttrs
Date: Mon, 26 Oct 2026 15:30:19 +0000
Message-ID: <579274.patch.29060aad4aea@nixpkgs.nixlore.dev>
In-Reply-To: <579274@nixpkgs.nixlore.dev>
References: <579274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579274/commits/29060aad4aea87f67903c537645fb6ea368ce663
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-ttf/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openttd-ttf/package.nix b/pkgs/by-name/op/openttd-ttf/package.nix
index dc0dfb581177..a60c8c13e045 100644
--- a/pkgs/by-name/op/openttd-ttf/package.nix
+++ b/pkgs/by-name/op/openttd-ttf/package.nix
@@ -35,6 +35,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ))
   ];
 
+  strictDeps = true;
+
   buildPhase = ''
     runHook preBuild
     # The font files already exist, force a rebuild
@@ -57,6 +59,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru.tests.withCheck = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/OpenTTD/OpenTTD-TTF";
     changelog = "https://github.com/OpenTTD/OpenTTD-TTF/releases/tag/${finalAttrs.version}";
