From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] vencord: 1.13.6 -> 1.13.8
Date: Sat, 03 Jan 2026 20:22:58 +0000
Message-ID: <476689.patch.69c8b15e36bf@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/69c8b15e36bfc586995f5ca01dff20f468bcbf8e
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a3c746451fbc4a59f84f4aedabec9b513232824)
---
 pkgs/by-name/ve/vencord/fix-deps.patch | 8 +++++---
 pkgs/by-name/ve/vencord/package.nix    | 6 +++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/fix-deps.patch b/pkgs/by-name/ve/vencord/fix-deps.patch
index 7e9757080b5e..01ce29da97bb 100644
--- a/pkgs/by-name/ve/vencord/fix-deps.patch
+++ b/pkgs/by-name/ve/vencord/fix-deps.patch
@@ -1,13 +1,15 @@
 diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index 2ba2d317..9758074b 100644
+index 92c50e4e..67a306eb 100644
 --- a/pnpm-lock.yaml
 +++ b/pnpm-lock.yaml
-@@ -162,7 +162,7 @@ importers:
+@@ -156,8 +156,8 @@ importers:
          specifier: ^22.13.4
          version: 22.13.13
        '@types/react':
 -        specifier: 18.3.1
+-        version: 18.3.1
 +        specifier: 19.0.12
-         version: 19.0.12
++        version: 19.0.12
        '@types/react-dom':
          specifier: 18.3.1
+         version: 18.3.1
diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 9482fc11f5a1..a13e5fb9e05e 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.13.6";
+  version = "1.13.8";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QY23r5URr0yDuZXamnW7Nrp+GAJOZ2Q+yZiyEHB8+o8=";
+    hash = "sha256-qVR5LcRWuh5KUoK0VRTpjEK3Er8VNjb71NP5G3RSDQM=";
   };
 
   patches = [ ./fix-deps.patch ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     (pnpm_10.fetchDeps {
       inherit (finalAttrs) pname src;
       fetcherVersion = 2;
-      hash = "sha256-5MjxEs+jbowJJbJ9+Z+vppFImpB+PZzEhntwRAgv+xM=";
+      hash = "sha256-M9yZxBtuZg5KwG2Sli+f6Ionwccq7F7tI8/FnP1iObA=";
     }).overrideAttrs
       { inherit (finalAttrs) patches postPatch; };
 
