From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Fri, 25 Jul 2025 19:15:47 +0000
Message-ID: <428430.patch.d0b787a62739@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430/commits/d0b787a62739657b585e9c91dfcc8352fd18f8c1
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsStatic injects { NIX_CFLAGS_COMPILE = " -static"; }. When
__structuredAttrs is true, it must inject { env.NIX_CFLAGS_COMPILE = "
-static"; } instead, as attributes outside env are ignored.
---
 pkgs/stdenv/adapters.nix | 34 ++++++++++++++++++----------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 5c359014ba26..84369a269331 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -135,22 +135,24 @@ rec {
           else
             (mkDerivationSuper args).overrideAttrs (
               args:
-              if args ? env.NIX_CFLAGS_LINK then
-                {
-                  env = args.env // {
-                    NIX_CFLAGS_LINK = toString args.env.NIX_CFLAGS_LINK + " -static";
-                  };
-                }
-              else
-                {
-                  NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
-                }
-                // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
-                  configureFlags = (args.configureFlags or [ ]) ++ [
-                    "--disable-shared" # brrr...
-                  ];
-                  cmakeFlags = (args.cmakeFlags or [ ]) ++ [ "-DCMAKE_SKIP_INSTALL_RPATH=On" ];
-                }
+              (
+                if (args.__structuredAttrs or false) || (args ? env.NIX_CFLAGS_LINK) then
+                  {
+                    env = (args.env or { }) // {
+                      NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -static";
+                    };
+                  }
+                else
+                  {
+                    NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
+                  }
+              )
+              // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
+                configureFlags = (args.configureFlags or [ ]) ++ [
+                  "--disable-shared" # brrr...
+                ];
+                cmakeFlags = (args.cmakeFlags or [ ]) ++ [ "-DCMAKE_SKIP_INSTALL_RPATH=On" ];
+              }
             )
         );
       }
