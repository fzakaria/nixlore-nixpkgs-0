From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] top-level: use checkAssertWarn for config
Date: Sun, 19 Jul 2026 00:16:34 +0000
Message-ID: <543362.patch.0f05e8cf982f@nixpkgs.nixlore.dev>
In-Reply-To: <543362@nixpkgs.nixlore.dev>
References: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362/commits/0f05e8cf982ff5ee97119490d629409a2bca02ff
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/top-level/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 5980681041e0..aa99cf314093 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -156,15 +156,8 @@ let
   };
 
   config =
-    let
-      failedAssertionsString = lib.concatMapStringsSep "\n" (x: "- ${x.message}") (
-        lib.filter (x: !x.assertion) configEval.config.assertions
-      );
-    in
-    if failedAssertionsString != "" then
-      throw "Failed assertions:\n${failedAssertionsString}"
-    else
-      lib.showWarnings configEval.config.warnings configEval.config;
+    lib.asserts.checkAssertWarn configEval.config.assertions configEval.config.warnings
+      configEval.config;
 
   # A few packages make a new package set to draw their dependencies from.
   # (Currently to get a cross tool chain, or forced-i686 package.) Rather than
