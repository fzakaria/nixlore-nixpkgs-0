From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/darwin: drop bootstrap-tools dependency from SDK dependencies
Date: Sat, 10 Oct 2026 12:17:16 +0000
Message-ID: <572470.patch.b87c98dac692@nixpkgs.nixlore.dev>
In-Reply-To: <572470@nixpkgs.nixlore.dev>
References: <572470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572470/commits/b87c98dac692d08d50ef751a11e726786f6d3842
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
