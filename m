From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] regclient: 0.11.3 -> 0.11.5
Date: Wed, 19 Aug 2026 00:02:14 +0000
Message-ID: <554120.patch.dbaa578a08bb@nixpkgs.nixlore.dev>
In-Reply-To: <554120@nixpkgs.nixlore.dev>
References: <554120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554120/commits/dbaa578a08bb56d569188315bbc90bde345fbe91
X-GitHub-Login: isolatedwebappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29a5480f48891c42936aaca4e2aa78ae515044f9)
---
 pkgs/by-name/re/regclient/package.nix | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
index a0ef20843e8a..cb5ad5dbda68 100644
--- a/pkgs/by-name/re/regclient/package.nix
+++ b/pkgs/by-name/re/regclient/package.nix
@@ -19,15 +19,15 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "regclient";
-  version = "0.11.3";
+  version = "0.11.5";
 
   src = fetchFromGitHub {
     owner = "regclient";
     repo = "regclient";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-/gKvjyFOzyTsgMuqCqZaWl2yun7f+eboQ0iLuXHh4lI=";
+    sha256 = "sha256-tJBnNtuN9BIlGvHekrvziyBu5gFPzbID/09eAoM5VUc=";
   };
-  vendorHash = "sha256-P9ayAWvQY4WgmFTWzk2ZLQ5uwMvIsSfL73C99ROmze8=";
+  vendorHash = "sha256-jpXy3ZWj+JoDKU2r7FanKR8nQGIQPAL9GW4g//e5xZs=";
 
   outputs = [ "out" ] ++ bins;
 
@@ -66,10 +66,22 @@ buildGoModule (finalAttrs: {
     ''
   ) bins;
 
-  checkFlags = [
-    # touches network
-    "-skip=^ExampleNew$"
-  ];
+  checkFlags =
+    let
+      skip = [
+        # touch network
+        "^ExampleNew$"
+        "^TestIsLocal/regclient\\.org$"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        # The Nix sandbox does not have the /etc/nsswitch.conf file (`hosts: files dns`),
+        # so Go defaults to a DNS lookup instead of using the /etc/hosts file.
+        "^TestIsLocal/localhost\\.$"
+      ];
+    in
+    [
+      "-skip=${builtins.concatStringsSep "|" skip}"
+    ];
 
   passthru.tests = lib.mergeAttrsList (
     map (bin: {
