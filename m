From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/54] stdenv/darwin: drop bootstrap-tools dependency from SDK dependencies
Date: Tue, 13 Oct 2026 03:49:49 +0000
Message-ID: <573476.patch.f642bca26598@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/f642bca265984bc5181393c1a89fec2cf88b063b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxo was pulling in the stage 1 libiconv and gettext, which were linked
against the bootstrap tools. Aside from increasing the size of the libxo
closure (before: 283 MiB vs after: 68 MiB), having anything in the final
stage package set depend on the bootstrap tools is unwanted.
---
 pkgs/stdenv/darwin/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 83bf9cf58815..1b283459de3c 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -196,7 +196,6 @@ let
       ed
       expat
       flex
-      gettext
       groff
       jq
       kyua
@@ -271,6 +270,7 @@ let
   sdkPackages = prevStage: {
     inherit (prevStage)
       bashNonInteractive
+      gettext
       libpng
       libxml2
       libxo
@@ -1092,7 +1092,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 file
                 findutils
                 gawk
-                gettext
                 gnumake
                 gnused
                 gnutar
