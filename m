From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] top-level/stage: avoid capturing all arguments
Date: Sun, 19 Jul 2026 00:16:36 +0000
Message-ID: <543362.patch.07fc8ec25d0e@nixpkgs.nixlore.dev>
In-Reply-To: <543362@nixpkgs.nixlore.dev>
References: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362/commits/07fc8ec25d0ee886f5266e1f2ebcdcbe24dd1292
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/test/top-level/default.nix | 4 +++-
 pkgs/top-level/stage.nix        | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index cba4ad12a364..1fa66c0c5558 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -77,9 +77,11 @@ lib.recurseIntoAttrs {
           system = "aarch64-linux";
         };
       };
-      appended = cross.appendOverlays [ ];
+      empty = cross.appendOverlays [ ];
+      appended = cross.appendOverlays [ (_: _: { }) ];
     in
     assert cross.makeWrapper ? __spliced;
+    assert empty.makeWrapper ? __spliced;
     assert appended.makeWrapper ? __spliced;
     pkgs.emptyFile;
 
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 947a3c266cf7..a00d950f8f9e 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -81,7 +81,7 @@ in
   # A list of overlays (Additional `self: super: { .. }` customization
   # functions) to be fixed together in the produced package set
   overlays,
-}@args:
+}:
 
 let
   stdenvAdapters =
@@ -269,7 +269,7 @@ let
       if extraOverlays == [ ] then
         self.__splicedPackages
       else
-        nixpkgsFun { overlays = args.overlays ++ extraOverlays; };
+        nixpkgsFun { overlays = overlays ++ extraOverlays; };
 
     # NOTE: each call to extend causes a full nixpkgs rebuild, adding ~130MB
     #       of allocations. DO NOT USE THIS IN NIXPKGS.
