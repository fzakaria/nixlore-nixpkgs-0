From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morewaita-icon-theme: propagate adwaita-icon-theme
Date: Wed, 25 Mar 2026 10:37:43 +0000
Message-ID: <503321.patch.fb29b53f462c@nixpkgs.nixlore.dev>
In-Reply-To: <503321@nixpkgs.nixlore.dev>
References: <503321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503321/commits/fb29b53f462cdc79ba1cd41dae513813b3caffff
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morewaita-icon-theme/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/morewaita-icon-theme/package.nix b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
index 51c986f1fdbd..82413b29852c 100644
--- a/pkgs/by-name/mo/morewaita-icon-theme/package.nix
+++ b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  adwaita-icon-theme,
   gtk3,
   xdg-utils,
   nix-update-script,
@@ -26,6 +27,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     xdg-utils
   ];
 
+  propagatedBuildInputs = [
+    adwaita-icon-theme
+  ];
+
   installPhase = ''
     runHook preInstall
 
