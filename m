From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restman: 0.3.0 -> 0.4.9
Date: Sun, 26 Apr 2026 19:20:07 +0000
Message-ID: <513770.patch.8eed2073da71@nixpkgs.nixlore.dev>
In-Reply-To: <513770@nixpkgs.nixlore.dev>
References: <513770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513770/commits/8eed2073da711482aa1636b76c79f1ce9ecebfe2
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restman/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/restman/package.nix b/pkgs/by-name/re/restman/package.nix
index 7512dbe64165..fc45cf744e9f 100644
--- a/pkgs/by-name/re/restman/package.nix
+++ b/pkgs/by-name/re/restman/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildGoModule,
   testers,
   restman,
@@ -8,16 +9,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "restman";
-  version = "0.3.0";
+  version = "0.4.9";
 
   src = fetchFromGitHub {
     repo = "restman";
     owner = "jackMort";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KN3iahDdPSHPnGEacsmaVMRNI3mV9qrH3HyJOTtB2hA=";
+    hash = "sha256-advp7w9SbMKcuvQhR7pF95VV4J6hUl8rV+9Uu4EaGpc=";
   };
 
-  vendorHash = "sha256-hXd7E6yowuY3+ZpGyCzlcqwFqFrQzXBWYRMjsrxBlwI=";
+  patches = [
+    (fetchpatch {
+      # fix for tests committed shortly after 0.4.9
+      url = "https://github.com/jackMort/Restman/commit/2d5edd4e4faa0499bf93741fed250f8f13efa9c3.patch";
+      hash = "sha256-Mv7+eAKczR4YZDdevK60I1WZrmEumqsXhXMQVwu1zLo=";
+    })
+  ];
+
+  vendorHash = "sha256-+qjJhDQvZi+SstE2uo+2hsoG2MTRdI6d79Vga3/7gTY=";
 
   ldflags = [
     "-s"
