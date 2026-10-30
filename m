From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: use system aws-lc and sqlite
Date: Fri, 30 Oct 2026 13:45:10 +0000
Message-ID: <580987.patch.9311fc5d0489@nixpkgs.nixlore.dev>
In-Reply-To: <580987@nixpkgs.nixlore.dev>
References: <580987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580987/commits/9311fc5d048986e7a47a050722d56d354a07b6a1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to
use our system versions of some common libraries, incl. aws-lc and
libsqlite3.

ref: https://github.com/screwys/Rufin/blob/71c2528262ab4bab2c01322162c1e1aa30bd2155/Cargo.toml#L119
ref: https://github.com/screwys/Rufin/blob/71c2528262ab4bab2c01322162c1e1aa30bd2155/Cargo.toml#L131
---
 pkgs/by-name/ru/rufin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index 10ef52db55d3..b11ce002c811 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
   cacert,
   cargo,
   cmake,
@@ -15,6 +16,7 @@
   ninja,
   pkg-config,
   rustc,
+  sqlite,
   wrapGAppsHook4,
 }:
 
@@ -50,10 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     glib
     glib-networking
     gtk4
     libadwaita
+    sqlite
   ]
   ++ (with gst_all_1; [
     gstreamer
