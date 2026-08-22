From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frogatto: fix invalid unstable version scheme
Date: Sat, 22 Aug 2026 10:03:29 +0000
Message-ID: <555346.patch.3bfcc7e5043b@nixpkgs.nixlore.dev>
In-Reply-To: <555346@nixpkgs.nixlore.dev>
References: <555346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555346/commits/3bfcc7e5043b2772b7ba401dc2f212e24434a0f8
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820

Both the game, and the engine seem to have a 4.0.0 version, but it was
made 2023-04-17, when the version we're using is older, so 0 it is.

Those releases are:
- https://github.com/frogatto/frogatto/releases/tag/4.0.0
- https://github.com/anura-engine/anura/releases/tag/v4.0.0

The game has a 1.3.1 version, here: https://github.com/frogatto/frogatto/releases/tag/1.3.1
---
 pkgs/by-name/fr/frogatto/data.nix   | 2 +-
 pkgs/by-name/fr/frogatto/engine.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frogatto/data.nix b/pkgs/by-name/fr/frogatto/data.nix
index c1b43013d178..c163739b566b 100644
--- a/pkgs/by-name/fr/frogatto/data.nix
+++ b/pkgs/by-name/fr/frogatto/data.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "frogatto-data";
-  version = "unstable-2023-02-27";
+  version = "1.3.1-unstable-2023-02-27";
 
   src = fetchFromGitHub {
     owner = "frogatto";
diff --git a/pkgs/by-name/fr/frogatto/engine.nix b/pkgs/by-name/fr/frogatto/engine.nix
index ba6ab8eef203..1e6e6d86e26f 100644
--- a/pkgs/by-name/fr/frogatto/engine.nix
+++ b/pkgs/by-name/fr/frogatto/engine.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation {
   pname = "anura-engine";
-  version = "unstable-2023-02-27";
+  version = "0-unstable-2023-02-27";
 
   src = fetchFromGitHub {
     owner = "anura-engine";
