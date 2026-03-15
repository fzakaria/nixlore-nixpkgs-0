From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgsStatic: use -static-pie rather than -static
Date: Sun, 15 Mar 2026 18:32:21 +0000
Message-ID: <500172.patch.4c8ab775cd1f@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172/commits/4c8ab775cd1f99b63ad8e8f568862c447ffcdac2
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in _BEFORE as -static-pie and -shared take last one wins,
while -static and -shared always had -shared win.
---
 pkgs/stdenv/adapters.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 93debddba8a1..4b8286ba14b7 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -92,15 +92,15 @@ rec {
             (mkDerivationSuper args).overrideAttrs (
               args:
               (
-                if (args.__structuredAttrs or false) || (args ? env.NIX_CFLAGS_LINK) then
+                if (args.__structuredAttrs or false) || (args ? env.NIX_CFLAGS_LINK_BEFORE) then
                   {
                     env = (args.env or { }) // {
-                      NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -static";
+                      NIX_CFLAGS_LINK_BEFORE = toString (args.env.NIX_CFLAGS_LINK_BEFORE or "") + " -static-pie";
                     };
                   }
                 else
                   {
-                    NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
+                    NIX_CFLAGS_LINK_BEFORE = toString (args.NIX_CFLAGS_LINK_BEFORE or "") + " -static-pie";
                   }
               )
               // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
