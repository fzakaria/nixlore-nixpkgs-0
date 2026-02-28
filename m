From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: 4.2.0 -> 4.3.0, drop patches
Date: Sat, 28 Feb 2026 16:05:55 +0000
Message-ID: <494895.r3870545936@nixpkgs.nixlore.dev>
In-Reply-To: <494895@nixpkgs.nixlore.dev>
References: <494895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494895#pullrequestreview-3870545936
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What about handling the extra `.0` in the tag this way?
```diff
diff --git a/pkgs/by-name/fa/fastddsgen/package.nix b/pkgs/by-name/fa/fastddsgen/package.nix
index 2753a987bdba..66f8bd7e7344 100644
--- a/pkgs/by-name/fa/fastddsgen/package.nix
+++ b/pkgs/by-name/fa/fastddsgen/package.nix
@@ -10,12 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastddsgen";
-  version = "4.3.0.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "eProsima";
     repo = "Fast-DDS-Gen";
-    tag = "v${finalAttrs.version}";
+    # Version 4.3.0 has extra .0 in git tag. TODO Remove .0 for later versions if needed.
+    tag = "v${finalAttrs.version}.0";
     fetchSubmodules = true;
     hash = "sha256-yh92JYJFJVp2/rDpz9eAUlNDhtRoRHgCIRYfrADfA/c=";
   };
@@ -63,14 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = testers.testVersion {
     command = "${finalAttrs.meta.mainProgram} -version";
     package = finalAttrs.finalPackage;
-
-    # TODO Remove entire attribute (use default) in a future release
-    # Upstream tag is v4.3.0.0 but the reported version is 4.3.0
-    version =
-      let
-        inherit (finalAttrs.finalPackage) version;
-      in
-      if version == "4.3.0.0" then "4.3.0" else version;
   };
 
   meta = {
```

Otherwise LGTM.
