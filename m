From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] zitadel: fix setup of databases created by 2.71.x
Date: Mon, 07 Sep 2026 21:39:46 +0000
Message-ID: <561044.patch.f3d5c42ec7dc@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044/commits/f3d5c42ec7dc47f2e7e3c422af0d68e030c0c6e3
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zitadel setup` fails at step 64_change_push_position with "type
eventstore.command2[] does not exist" on every database that never ran
step 64, which includes all 2.71.x databases. Since this package moves
users from 2.71.7 straight to 4.x, every existing services.zitadel
instance would hit it.

Apply the proposed upstream fix, which creates the type in step 64
with the same idempotent block that step 70 uses. Drop it once
zitadel/zitadel#13040 is merged.

Tested with a database created by 2.71.7: setup of unpatched 4.20.3
fails as above; with the patch, setup completes, the existing data is
still there, new events can be pushed, and a second setup run
completes. Fresh databases and databases that already ran step 64 are
unaffected.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/zi/zitadel/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 827b1d61b62a..30fe7873eb92 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   callPackage,
   fetchFromGitHub,
+  fetchpatch,
   lib,
 
   buf,
@@ -188,6 +189,17 @@ buildGoModule (finalAttrs: {
 
   src = zitadelRepo;
 
+  patches = [
+    # `zitadel setup` fails at step 64 with "type eventstore.command2[] does
+    # not exist" on databases that never ran step 64, e.g. every 2.71.x one.
+    # https://github.com/zitadel/zitadel/issues/13039
+    (fetchpatch {
+      name = "setup-64-create-command2-type.patch";
+      url = "https://github.com/zitadel/zitadel/commit/c4ac8a10324a6f4fcbaaf44b5aa4c97ceb2411df.patch";
+      hash = "sha256-v0MzY4CSAjG13IeNppoyWhioNYmUCdDCYOn4j3Rbmug=";
+    })
+  ];
+
   nativeBuildInputs = [
     dart-sass
     statik
