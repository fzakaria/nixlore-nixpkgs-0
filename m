From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] fbcat: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:26:52 +0000
Message-ID: <600701.patch.b00324b64eae@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701/commits/b00324b64eae39a77f308824e586bf637ec02ca1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbcat/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fb/fbcat/package.nix b/pkgs/by-name/fb/fbcat/package.nix
index 3ee6d901d38d..ba6974a672e0 100644
--- a/pkgs/by-name/fb/fbcat/package.nix
+++ b/pkgs/by-name/fb/fbcat/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   netpbm,
 }:
 
@@ -16,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ORzcd8XGy2BfwuPK5UX+K5Z+FYkb+tdg/gHl3zHjvbk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/fbgrab
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     substituteInPlace fbgrab \
       --replace 'pnmtopng' '${netpbm}/bin/pnmtopng' \
