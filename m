From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tzdata: only use `bashNonInteractive` where available
Date: Sun, 04 Oct 2026 15:32:51 +0000
Message-ID: <570196.patch.9075ff068912@nixpkgs.nixlore.dev>
In-Reply-To: <570196@nixpkgs.nixlore.dev>
References: <570196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570196/commits/9075ff0689125348f63ef34284f2ca5b5ff79a0e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bashNonInteractive` is not available on MinGW, so `tzdata` could not
be cross-compiled for Windows. Leave it out on platforms where it is
unavailable.

This is a no-op for every platform that has `bashNonInteractive`.
---
 pkgs/by-name/tz/tzdata/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 1d6cb31e1d2b..2fc9af7ca4f8 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -36,7 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildOutputs = [ ];
 
-  buildInputs = [ bashNonInteractive ]; # for 'tzselect'
+  buildInputs =
+    # For `tzselect`'s shebang. Where `bashNonInteractive` is unavailable
+    # (e.g. MinGW), `tzselect` keeps its `#!/bin/bash`, which is fine for now
+    # as we're not going to run it there anyways.
+    lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
 
   strictDeps = true;
 
