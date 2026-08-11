From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv/make-derivation: move variable to higher scope
Date: Tue, 11 Aug 2026 04:33:26 +0000
Message-ID: <551346.patch.6f31b853d477@nixpkgs.nixlore.dev>
In-Reply-To: <551346@nixpkgs.nixlore.dev>
References: <551346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551346/commits/6f31b853d477d8ffd9890103ec6ddb3fc759704c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..21d1c79848fd 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -77,6 +77,7 @@ let
     "trivialautovarinit"
     "zerocallusedregs"
   ];
+  isErroneous = flag: !elem flag knownHardeningFlags;
 
   removedOrReplacedAttrNames = [
     "checkInputs"
@@ -511,8 +512,6 @@ let
                 concatMapStrings (ix: "element ${toString ix} of ") ([ index ] ++ positions)
               }${name} for ${attrs.name or attrs.pname}"
           ) 1 deps) deps;
-
-      isErroneous = flag: !elem flag knownHardeningFlags;
     in
     if
       # Check if any hardening flag is erroneous
