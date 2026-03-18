From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakedir: move CFLAGS into env for structuredAttrs
Date: Wed, 18 Mar 2026 19:48:09 +0000
Message-ID: <501124.patch.841f8e50cb7e@nixpkgs.nixlore.dev>
In-Reply-To: <501124@nixpkgs.nixlore.dev>
References: <501124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501124/commits/841f8e50cb7ec4f27c3accb2cb7aadd38d17dc4f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakedir/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fakedir/package.nix b/pkgs/by-name/fa/fakedir/package.nix
index 4103cc9c7133..4eb3b675602c 100644
--- a/pkgs/by-name/fa/fakedir/package.nix
+++ b/pkgs/by-name/fa/fakedir/package.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wPseLfbRffX0Pr4TxJh59cmuY1OEfSDTvM2KrORafKs=";
   };
 
-  CFLAGS = "-Ofast -DSTRIP_DEBUG";
+  env.CFLAGS = toString [
+    "-Ofast"
+    "-DSTRIP_DEBUG"
+  ];
 
   installPhase = ''
     install -Dm755 libfakedir.dylib $out/lib/libfakedir.dylib
