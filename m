From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lpac: install docs
Date: Thu, 21 Aug 2025 13:24:50 +0000
Message-ID: <435574.patch.ac7a93fb4a4e@nixpkgs.nixlore.dev>
In-Reply-To: <435574@nixpkgs.nixlore.dev>
References: <435574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435574/commits/ac7a93fb4a4ed9cabb6012c59000bc5218b57c4d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regrettably there's no manpages yet, but USAGE.md and ENVVARS.md are
super useful.
---
 pkgs/by-name/lp/lpac/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lp/lpac/package.nix b/pkgs/by-name/lp/lpac/package.nix
index 4b57a53a441a..42eeb48f995e 100644
--- a/pkgs/by-name/lp/lpac/package.nix
+++ b/pkgs/by-name/lp/lpac/package.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     pcsclite
   ];
 
+  postInstall = ''
+    mkdir -p $out/share/doc/lpac
+    cp -vr $src/docs/* $out/share/doc/lpac
+  '';
+
   passthru = {
     updateScript = nix-update-script { attrPath = finalAttrs.pname; };
   };
