From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "lib/strings.concatLines: call concatStringsSep directly"
Date: Tue, 28 Apr 2026 08:08:49 +0000
Message-ID: <514350.patch.66f4e5d9886b@nixpkgs.nixlore.dev>
In-Reply-To: <514350@nixpkgs.nixlore.dev>
References: <514350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514350/commits/66f4e5d9886bb7da3055c4f7615f9d093acda60b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d7e6988c9b7bd7ada8662752ff654e4fde1a1426.
---
 lib/strings.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index d6170fdf39e3..848e61a65ddf 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -337,6 +337,7 @@ rec {
 
   /**
     Concatenate a list of strings, adding a newline at the end of each one.
+    Defined as `concatMapStrings (s: s + "\n")`.
 
     # Inputs
 
@@ -360,7 +361,7 @@ rec {
 
     :::
   */
-  concatLines = str: concatStringsSep "\n" str + "\n";
+  concatLines = concatMapStrings (s: s + "\n");
 
   /**
     Given string `s`, replace every occurrence of the string `from` with the string `to`.
