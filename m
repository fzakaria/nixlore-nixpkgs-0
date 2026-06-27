From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] astal.river: 0-unstable-2025-11-26 -> 0-unstable-2026-5-16
Date: Sat, 27 Jun 2026 00:33:30 +0000
Message-ID: <535870.patch.a9b8f1009aba@nixpkgs.nixlore.dev>
In-Reply-To: <535870@nixpkgs.nixlore.dev>
References: <535870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535870/commits/a9b8f1009aba65b37553bf8db5776362619927dc
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/modules/river.nix | 13 +++++--------
 pkgs/development/libraries/astal/modules/wl.nix    |  6 +-----
 2 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/astal/modules/river.nix b/pkgs/development/libraries/astal/modules/river.nix
index bed2492189fe..21c4dfb76704 100644
--- a/pkgs/development/libraries/astal/modules/river.nix
+++ b/pkgs/development/libraries/astal/modules/river.nix
@@ -1,12 +1,9 @@
-{ buildAstalModule, json-glib }:
+{
+  buildAstalModule,
+  wl,
+}:
 buildAstalModule {
   name = "river";
-  buildInputs = [ json-glib ];
+  buildInputs = [ wl ];
   meta.description = "Astal module for River using IPC";
-
-  postUnpack = ''
-    rm -rf $sourceRoot/subprojects
-    mkdir -p $sourceRoot/subprojects
-    cp -r --remove-destination $src/lib/wayland-glib $sourceRoot/subprojects/wayland-glib
-  '';
 }
diff --git a/pkgs/development/libraries/astal/modules/wl.nix b/pkgs/development/libraries/astal/modules/wl.nix
index 67b073cf9d1e..acac4dc1d554 100644
--- a/pkgs/development/libraries/astal/modules/wl.nix
+++ b/pkgs/development/libraries/astal/modules/wl.nix
@@ -1,9 +1,5 @@
-{
-  buildAstalModule,
-  wl-vapi-gen,
-}:
+{ buildAstalModule }:
 buildAstalModule {
   name = "wl";
-  buildInputs = [ wl-vapi-gen ];
   meta.description = "Astal module for wayland connection management";
 }
