From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goupile: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Sat, 21 Mar 2026 23:30:08 +0000
Message-ID: <502062.patch.41e30226dd10@nixpkgs.nixlore.dev>
In-Reply-To: <502062@nixpkgs.nixlore.dev>
References: <502062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502062/commits/41e30226dd102470de86124de965f52223d56ddb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goupile/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
index a99a5f88539e..91bf214ed0ab 100644
--- a/pkgs/by-name/go/goupile/package.nix
+++ b/pkgs/by-name/go/goupile/package.nix
@@ -43,7 +43,9 @@ stdenv'.mkDerivation (finalAttrs: {
   ];
 
   # pipe2() is only exposed with _GNU_SOURCE
-  NIX_CFLAGS_COMPILE = [ "-D_GNU_SOURCE" ];
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-D_GNU_SOURCE"
+  ];
 
   buildPhase = ''
     runHook preBuild
