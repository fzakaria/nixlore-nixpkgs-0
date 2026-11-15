From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] nemo-with-extensions: Remove nemo-fileroller
Date: Sun, 15 Nov 2026 05:49:24 +0000
Message-ID: <588480.patch.0ead27eb6141@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/0ead27eb6141ed6d528a3fa78b157de0a6616686
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfold provides its own nemo action.
---
 pkgs/by-name/ne/nemo-with-extensions/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-with-extensions/package.nix b/pkgs/by-name/ne/nemo-with-extensions/package.nix
index 03aa00431e99..161c61708850 100644
--- a/pkgs/by-name/ne/nemo-with-extensions/package.nix
+++ b/pkgs/by-name/ne/nemo-with-extensions/package.nix
@@ -5,9 +5,10 @@
   folder-color-switcher,
   nemo,
   nemo-emblems,
-  nemo-fileroller,
   nemo-python,
   python3,
+  # Not to be confused with Nemo actions.
+  # External Nemo actions should be added to environment.systemPackages.
   extensions ? [ ],
   useDefaultExtensions ? true,
 }:
@@ -20,7 +21,6 @@ let
       # Right now (only) nemo-share is missing
       folder-color-switcher
       nemo-emblems
-      nemo-fileroller
       nemo-python
     ];
   nemoPythonExtensionsDeps = lib.concatMap (x: x.nemoPythonExtensionDeps or [ ]) selectedExtensions;
