From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miriway: 25.02.1 -> 25.10
Date: Sat, 20 Sep 2025 14:14:31 +0000
Message-ID: <444649.patch.e575a9dcf1ea@nixpkgs.nixlore.dev>
In-Reply-To: <444649@nixpkgs.nixlore.dev>
References: <444649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444649/commits/e575a9dcf1eaf150245a545050e5071dba732dfd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miriway/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
index d99f1ca2ccaf..ac540d194537 100644
--- a/pkgs/by-name/mi/miriway/package.nix
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -5,23 +5,25 @@
   gitUpdater,
   nixosTests,
   bash,
+  boost,
   cmake,
   inotify-tools,
   pkg-config,
   mir,
   libxkbcommon,
   swaybg,
+  wayland,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miriway";
-  version = "25.02.1";
+  version = "25.10";
 
   src = fetchFromGitHub {
     owner = "Miriway";
     repo = "Miriway";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+HHHF9dhVYMxugJZckAnQduuSBLAw5StbwRJF5Fz+rU=";
+    hash = "sha256-VAYnIMspGKSeqg+9YG6WrmoeaNNg0uLE3Ht4jJZSLLk=";
   };
 
   postPatch = ''
@@ -41,8 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bash
+    boost
     mir
     libxkbcommon
+    wayland # wayland-server.pc, for mirwayland.pc
   ];
 
   postInstall = ''
