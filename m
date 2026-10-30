From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.reuse: unbreak"
Date: Fri, 30 Oct 2026 02:44:25 +0000
Message-ID: <580782.patch.d62742f1f4aa@nixpkgs.nixlore.dev>
In-Reply-To: <580782@nixpkgs.nixlore.dev>
References: <580782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580782/commits/d62742f1f4aaa15d7662b550c729ca32c7d7b80c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 56a93785335cfef11a7d9587c5704f34486846aa.
---
 pkgs/development/python-modules/reuse/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 9bd3612b6d43..2a726d609c72 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -75,11 +75,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   sphinxBuilders = [
-    # HACK: sphinxBuilders is currently broken with __structuredAttrs = true,
-    # and ignores all but the first array item. for now, pass them as a single
-    # space-separated entry. fixed on staging-next, but requires a mass-rebuild.
-    # TODO: revert to [ "html" "man" ] on staging-next.
-    "html man"
+    "html"
+    "man"
   ];
   sphinxRoot = "docs";
 
