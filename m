From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reuse: unbreak
Date: Thu, 29 Oct 2026 21:39:44 +0000
Message-ID: <580693.patch.56a93785335c@nixpkgs.nixlore.dev>
In-Reply-To: <580693@nixpkgs.nixlore.dev>
References: <580693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580693/commits/56a93785335cfef11a7d9587c5704f34486846aa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reuse/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 2a726d609c72..9bd3612b6d43 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -75,8 +75,11 @@ buildPythonPackage (finalAttrs: {
   ];
 
   sphinxBuilders = [
-    "html"
-    "man"
+    # HACK: sphinxBuilders is currently broken with __structuredAttrs = true,
+    # and ignores all but the first array item. for now, pass them as a single
+    # space-separated entry. fixed on staging-next, but requires a mass-rebuild.
+    # TODO: revert to [ "html" "man" ] on staging-next.
+    "html man"
   ];
   sphinxRoot = "docs";
 
