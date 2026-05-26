From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] build-support/hg: remove throwIf usage
Date: Tue, 26 May 2026 18:28:49 +0000
Message-ID: <524535.patch.dded3e398fff@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/dded3e398fff143c3fc25e2e27db95c89f209fd3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchhg/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index 7f4ed2ff3e8c..d53e39699d35 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -30,14 +30,18 @@ lib.extendMkDerivation {
 
       outputHashAlgo = if finalAttrs.hash != null && finalAttrs.hash != "" then null else "sha256";
       outputHashMode = "recursive";
-      outputHash = lib.throwIf (hash != null && sha256 != null) "Only one of sha256 or hash can be set" (
-        if finalAttrs.hash != null then
-          finalAttrs.hash
-        else if sha256 != null then
-          sha256
+      outputHash =
+        if (hash != null && sha256 != null) then
+          throw "Only one of sha256 or hash can be set"
         else
-          ""
-      );
+          (
+            if finalAttrs.hash != null then
+              finalAttrs.hash
+            else if sha256 != null then
+              sha256
+            else
+              ""
+          );
 
       inherit url rev hash;
       inherit preferLocalBuild;
