From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] farbfeld: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:32 +0000
Message-ID: <600690.patch.eebd877cd47a@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/eebd877cd47ac19175c0e81227bef7a66aafb8a0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/farbfeld/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fa/farbfeld/package.nix b/pkgs/by-name/fa/farbfeld/package.nix
index a94ed6840c26..a6308b1a2f7f 100644
--- a/pkgs/by-name/fa/farbfeld/package.nix
+++ b/pkgs/by-name/fa/farbfeld/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
+  bashNonInteractive,
   file,
   libpng,
   libjpeg,
@@ -17,7 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0ap7rcngffhdd57jw9j22arzkbrhwh0zpxhwbdfwl8fixlhmkpy7";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of 2ff
     libpng
     libjpeg
   ];
