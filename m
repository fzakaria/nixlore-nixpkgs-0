From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] litellm: read extras from oldAttrs
Date: Fri, 23 Oct 2026 07:24:02 +0000
Message-ID: <577695.patch.303374f4ad39@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/303374f4ad396d4a1e0ce7418ea06c4d6101fdd2
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/li/litellm/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/litellm/package.nix b/pkgs/by-name/li/litellm/package.nix
index 015ba536f137..2a4f10d0ffd0 100644
--- a/pkgs/by-name/li/litellm/package.nix
+++ b/pkgs/by-name/li/litellm/package.nix
@@ -1,14 +1,15 @@
-{ python3Packages }:
+{ lib, python3Packages }:
 
-let
-  litellm = python3Packages.litellm;
-in
 python3Packages.toPythonApplication (
-  litellm.overridePythonAttrs (oldAttrs: {
+  python3Packages.litellm.overridePythonAttrs (oldAttrs: {
     dependencies =
       (oldAttrs.dependencies or [ ])
-      ++ litellm.optional-dependencies.proxy
-      ++ litellm.optional-dependencies.extra_proxy
-      ++ litellm.optional-dependencies.proxy-runtime;
+      ++ lib.concatAttrValues (
+        lib.getAttrs [
+          "proxy"
+          "extra_proxy"
+          "proxy-runtime"
+        ] oldAttrs.optional-dependencies
+      );
   })
 )
