From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ffcast: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:35 +0000
Message-ID: <600694.patch.ea6d5b6e8b6b@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/ea6d5b6e8b6b1040dc021c036a1f1db6ea5c7e80
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffcast/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ff/ffcast/package.nix b/pkgs/by-name/ff/ffcast/package.nix
index 9e1e0575da4f..04f0dc494dcf 100644
--- a/pkgs/by-name/ff/ffcast/package.nix
+++ b/pkgs/by-name/ff/ffcast/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   makeWrapper,
   perl,
+  bashNonInteractive,
   ffmpeg-full,
   gawk,
   imagemagick,
@@ -25,12 +26,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-kxqwDGEguFTFHkQzXctXqxslt0+bYnfUdQ8C/8+eTXo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     makeWrapper
     perl # for pod2man
   ];
 
+  # Shebang of ffcast
+  buildInputs = [ bashNonInteractive ];
+
   configureFlags = [ "--disable-xrectsel" ];
 
   postInstall =
