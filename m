From: "Jameel Al-Aziz" <jameel@bastion.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencloud: don't regenerate mocks at build time
Date: Thu, 30 Jul 2026 05:27:13 +0000
Message-ID: <547305.patch.a5f5d354f9ac@nixpkgs.nixlore.dev>
In-Reply-To: <547305@nixpkgs.nixlore.dev>
References: <547305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547305/commits/a5f5d354f9ac39936dcad40f9e9f6c4c9d757ff6
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 37 mockery-generated files are committed upstream, so regenerating them
during the build is redundant. Make $(MOCKERY) a no-op and drop the go-mockery
dependency, matching the existing handling of the protobuf bindings.

Besides removing a build dependency, this stops opencloud from rebuilding on
every go-mockery bump and decouples it from mockery's codegen behaviour. The
latter matters here: mockery 3.6.0 fixed its auto-generated code detection,
which makes it skip the protobuf service interfaces requested by
protogen/.mockery.yaml, so building against mockery >= 3.6 otherwise fails
with "interface not found in source".

Note that upstream pins mockery v3.4.0 in .bingo/mockery.mod, but bingo
resolves that by fetching over the network, so nixpkgs cannot use it and has
been substituting its own go-mockery instead.

https://github.com/vektra/mockery/releases/tag/v3.6.0

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/op/opencloud/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 6f9b665171fd..65e505dd3880 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -6,7 +6,6 @@
   ncurses,
   gettext,
   pigeon,
-  go-mockery,
   protoc-go-inject-tag,
   libxcrypt,
   vips,
@@ -20,7 +19,8 @@ let
   bingoBinsMakefile = builtins.concatStringsSep "\n" (
     lib.mapAttrsToList (n: v: "${n} := ${v}\n\\$(${n}):") {
       GO_XGETTEXT = "xgettext";
-      MOCKERY = "mockery";
+      # no need to generate mocks, as they are in-repo already
+      MOCKERY = "true";
       PIGEON = "pigeon";
       PROTOC_GO_INJECT_TAG = "protoc-go-inject-tag";
     }
@@ -76,7 +76,6 @@ buildGoModule (finalAttrs: {
     ncurses
     gettext
     pigeon
-    go-mockery
     protoc-go-inject-tag
     pkg-config
   ];
