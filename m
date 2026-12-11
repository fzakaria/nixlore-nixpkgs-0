From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pipes: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:26:55 +0000
Message-ID: <600701.patch.4c8413328964@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701/commits/4c8413328964c58192191c1287587847202e699d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipes/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pi/pipes/package.nix b/pkgs/by-name/pi/pipes/package.nix
index 77aeedd5bc64..6b0e1c20c772 100644
--- a/pkgs/by-name/pi/pipes/package.nix
+++ b/pkgs/by-name/pi/pipes/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   ncurses,
 }:
@@ -18,8 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-856OWlnNiGB20571TJg7Ayzcz4r6NqdW5DMDiim09mc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of the wrapped pipes.sh
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     mkdir $out -p
     make PREFIX=$out/ install
