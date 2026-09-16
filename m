From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave{,-origin}: fix unpackPhase on darwin with sandbox=false
Date: Wed, 16 Sep 2026 02:02:45 +0000
Message-ID: <563748.patch.aa4644ed3f19@nixpkgs.nixlore.dev>
In-Reply-To: <563748@nixpkgs.nixlore.dev>
References: <563748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563748/commits/aa4644ed3f19aac8de29cf3d252a39113f9b6166
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The archive has not one but two root level entities: the actual .app and
a " " (yes, single space character) symlink that points to
`/Applications`. In sandbox, it's a dead symlink so it's not consider by
unpack logic. But without sandbox, it is, which makes unpack fail
because of ambiguous sourceRoot.

Fixes #563147
---
 pkgs/applications/networking/browsers/brave/make-brave.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 9cd91caaee97..df6293ff5ac7 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -191,6 +191,8 @@ stdenv.mkDerivation {
 
   src = fetchurl { inherit (archive) url sha256; };
 
+  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "${darwinApp}.app";
+
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
