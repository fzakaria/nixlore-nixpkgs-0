From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cross: remove redox
Date: Sun, 05 Apr 2026 20:42:44 +0000
Message-ID: <507066.patch.eb9b20d313be@nixpkgs.nixlore.dev>
In-Reply-To: <507066@nixpkgs.nixlore.dev>
References: <507066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507066/commits/eb9b20d313be7e12c561127a7bc605bcf3781fc2
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This relied on something that was removed in
4949737a386f5d88d3525807384f87a5e3a26772.
---
 pkgs/top-level/release-cross.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 29ad442a54b7..cd8e473c414b 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -291,10 +291,6 @@ in
   x86_64-netbsd = mapTestOnCross systems.examples.x86_64-netbsd common;
   x86_64-openbsd = mapTestOnCross systems.examples.x86_64-openbsd common;
 
-  # we test `embedded` instead of `linuxCommon` because very few packages
-  # successfully cross-compile to Redox so far
-  x86_64-redox = mapTestOnCross systems.examples.x86_64-unknown-redox embedded;
-
   # Cross-built bootstrap tools for every supported platform
   bootstrapTools =
     let
