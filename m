From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamripper: add patch to ignore HTTP chunking
Date: Tue, 23 Dec 2025 07:53:18 +0000
Message-ID: <473515.patch.c9e228e1d8de@nixpkgs.nixlore.dev>
In-Reply-To: <473515@nixpkgs.nixlore.dev>
References: <473515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473515/commits/c9e228e1d8de06a7687774649603cd05241867ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bc28771d583183026c6906b797b73d7e0e5f562)
---
 pkgs/by-name/st/streamripper/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/st/streamripper/package.nix b/pkgs/by-name/st/streamripper/package.nix
index 92ae81268f2f..69241c08bfe0 100644
--- a/pkgs/by-name/st/streamripper/package.nix
+++ b/pkgs/by-name/st/streamripper/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   fetchDebianPatch,
   glib,
   pkg-config,
@@ -34,6 +35,13 @@ stdenv.mkDerivation rec {
       patch = "873964-http";
       hash = "sha256-D6koUCbnJHtRuq2zZy9VrxymuGXN1COacbQhphgB8qo=";
     })
+    # fix SR_ERROR_INVALID_METADATA caused by HTTP chunking
+    # (https://sourceforge.net/p/streamripper/bugs/193/#6a82)
+    (fetchpatch {
+      name = "streamripper-http-1.0.patch";
+      url = "https://sourceforge.net/p/streamripper/bugs/_discuss/thread/df13e77a/6a82/attachment/streamripper-http-1.0.patch";
+      hash = "sha256-EhkxAqMcRJ4IJ6BLrpSQu6FomfEbxvgAu12vaDdNqEU=";
+    })
   ];
 
   nativeBuildInputs = [ pkg-config ];
