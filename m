From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scalene: unmark broken on aarch64-darwin
Date: Thu, 12 Nov 2026 19:13:48 +0000
Message-ID: <587318.patch.fab5b4560572@nixpkgs.nixlore.dev>
In-Reply-To: <587318@nixpkgs.nixlore.dev>
References: <587318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587318/commits/fab5b45605724e1de592ca77359e9528256064d2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream 2.4.0 restructure resolved the old x86/arm64 mismatch:
every object now builds with the same universal arch set, so linking
succeeds. Verified on aarch64-darwin for python313 and python314:
508 tests pass, 16 skipped.

Assisted-by: Devin SWE-2 High
---
 pkgs/development/python-modules/scalene/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
index 9062ecdcf42e..aef7960b8b62 100644
--- a/pkgs/development/python-modules/scalene/default.nix
+++ b/pkgs/development/python-modules/scalene/default.nix
@@ -149,11 +149,6 @@ buildPythonPackage (finalAttrs: {
     badPlatforms = [
       # The scalene doesn't seem to account for arm64 linux
       "aarch64-linux"
-
-      # On darwin, builds mistakenly compile one part as x86 and the
-      # other as arm64 then tries to link them into a single binary
-      # which fails.
-      "aarch64-darwin"
     ];
   };
 })
