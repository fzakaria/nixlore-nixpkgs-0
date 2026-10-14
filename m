From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/82] stdenv/darwin: drop bootstrap-tools dependency from SDK dependencies
Date: Wed, 14 Oct 2026 12:57:08 +0000
Message-ID: <574002.patch.73ae9782ec47@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/73ae9782ec47b33e4de43764772420a61567e318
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
index 3c9305f0fc9f..80a4e9217a73 100644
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
@@ -1087,7 +1087,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 file
                 findutils
                 gawk
-                gettext
                 gnumake
                 gnused
                 gnutar
