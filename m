From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revive: 1.11.0 -> 1.13.0
Date: Thu, 15 Jan 2026 03:27:00 +0000
Message-ID: <480243.patch.e97e9dd9dbef@nixpkgs.nixlore.dev>
In-Reply-To: <480243@nixpkgs.nixlore.dev>
References: <480243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480243/commits/e97e9dd9dbef5c23a267139c0a6d8a9e881873a3
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revive/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
index 033bf06de470..696fa632db4f 100644
--- a/pkgs/by-name/re/revive/package.nix
+++ b/pkgs/by-name/re/revive/package.nix
@@ -4,17 +4,23 @@
   go,
   lib,
   makeWrapper,
+  stdenvNoCC,
 }:
 
 buildGoModule rec {
   pname = "revive";
-  version = "1.11.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "mgechev";
     repo = "revive";
     tag = "v${version}";
-    hash = "sha256-89BlSc2tgxAJUGZM951fF+0H+SOsl0+xz/G18neRZxI=";
+    # The hash differs between darwin and linux.
+    hash =
+      if stdenvNoCC.hostPlatform.isDarwin then
+        "sha256-BwiZSLg9amqFCK2W66WY3Xhn6cR2dW11d2YUfcwCYqk="
+      else
+        "sha256-ni/YDivXo9THcEsef5fAnoMrjVagSXOEvRmVVO1OO4w=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -24,7 +30,15 @@ buildGoModule rec {
       rm -rf $out/.git
     '';
   };
-  vendorHash = "sha256-ZxTBGcGSRWlYFBz0+5wR/9d8p7lvjJjyId5VNIVW9rQ=";
+  vendorHash = "sha256-cYvOOD+6ETmOwzbJwTTnODykGRhXlMWri1dWF4nDV6M=";
+
+  postPatch = ''
+    # Package `tools` is only a placeholder, which helps `renovate` discover
+    # all indirect dependencies. It should not be imported in production code,
+    # otherwise the build will fail with
+    # `main module (github.com/mgechev/revive) does not contain package github.com/mgechev/revive/tools`.
+    rm -rf tools
+  '';
 
   ldflags = [
     "-s"
