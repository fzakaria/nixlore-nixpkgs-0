From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osv-scanner: add passthru.updateScript
Date: Sun, 18 Oct 2026 17:07:15 +0000
Message-ID: <575666.patch.dbc03a3c58a0@nixpkgs.nixlore.dev>
In-Reply-To: <575666@nixpkgs.nixlore.dev>
References: <575666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575666/commits/dbc03a3c58a00755a26c09ff232667c01096a414
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5 (claude-sonnet-5)
(cherry picked from commit 60e45348701f6a505bfa5d082875493a5d7913a7)
---
 pkgs/by-name/os/osv-scanner/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osv-scanner/package.nix b/pkgs/by-name/os/osv-scanner/package.nix
index 3959d6de4534..d51baaea9beb 100644
--- a/pkgs/by-name/os/osv-scanner/package.nix
+++ b/pkgs/by-name/os/osv-scanner/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGo127Module,
   fetchFromGitHub,
+  nix-update-script,
   testers,
   osv-scanner,
 }:
@@ -34,8 +35,11 @@ buildGo127Module (finalAttrs: {
   # Tests require network connectivity to query https://api.osv.dev.
   doCheck = false;
 
-  passthru.tests.version = testers.testVersion {
-    package = osv-scanner;
+  passthru = {
+    tests.version = testers.testVersion {
+      package = osv-scanner;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
