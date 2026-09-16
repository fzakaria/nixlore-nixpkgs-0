From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mrpack-install: fix build on darwin, modernize
Date: Wed, 16 Sep 2026 13:11:18 +0000
Message-ID: <563889.patch.cc6f2ff44a2a@nixpkgs.nixlore.dev>
In-Reply-To: <563889@nixpkgs.nixlore.dev>
References: <563889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563889/commits/cc6f2ff44a2a801a58d1ed44ed0310f5fd485e57
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrpack-install/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
index aa232e169d9b..70e26b0c6f3f 100644
--- a/pkgs/by-name/mr/mrpack-install/package.nix
+++ b/pkgs/by-name/mr/mrpack-install/package.nix
@@ -8,17 +8,14 @@
   nix-update-script,
 }:
 
-let
-  version = "0.16.10";
-in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "mrpack-install";
-  inherit version;
+  version = "0.16.10";
 
   src = fetchFromGitHub {
     owner = "nothub";
     repo = "mrpack-install";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mTAXFK97t10imdICpg0UI4YLF744oscJqoOIBG5GEkc=";
   };
 
@@ -26,8 +23,7 @@ buildGoModule {
 
   ldflags = [
     "-s"
-    "-w"
-    "-X github.com/nothub/mrpack-install/buildinfo.version=${version}"
+    "-X github.com/nothub/mrpack-install/buildinfo.Version=${finalAttrs.version}"
     "-X github.com/nothub/mrpack-install/buildinfo.date=1970-01-01T00:00:00Z"
   ];
 
@@ -51,6 +47,11 @@ buildGoModule {
         "TestClient_GetProjects_Slug"
         "TestClient_GetVersions"
         "TestGetPlayerUuid"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # /tmp is a symlink to /private/tmp on Darwin, breaking hardcoded path prefix checks
+        "TestPathTraversalAbsolute"
+        "TestPathTraversalRelative"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
@@ -79,4 +80,4 @@ buildGoModule {
     maintainers = with lib.maintainers; [ encode42 ];
     mainProgram = "mrpack-install";
   };
-}
+})
