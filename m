From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16.webui: 1.0.11 -> 2.0.0
Date: Mon, 26 Oct 2026 17:55:17 +0000
Message-ID: <579318.patch.c8c23166e52c@nixpkgs.nixlore.dev>
In-Reply-To: <579318@nixpkgs.nixlore.dev>
References: <579318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579318/commits/c8c23166e52cfc85589b15d3806ffb68f038ca5c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream moved tests to private repository [1]

* diff: https://github.com/stalwartlabs/webui/compare/v1.0.11...v2.0.0
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.0.0

[1] https://stalw.art/blog/protecting-stalwart/
---
 pkgs/by-name/st/stalwart_0_16/webui.nix | 13 +++----------
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
index 1fe478d7a925..3fdc4e0103af 100644
--- a/pkgs/by-name/st/stalwart_0_16/webui.nix
+++ b/pkgs/by-name/st/stalwart_0_16/webui.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "1.0.11";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-luaNHpPg7XHnPfQqhLEq+wW1/crXLogzyyltFr4mdBk=";
+    hash = "sha256-aV88bOi9zInbxm0dttDWW+2R44QvqeG/NnNwlurbZjY=";
   };
 
-  npmDepsHash = "sha256-qe9cSrvs6kWwgbOO0xL7MBaJvICOvyuLFVi9R0dgnXQ=";
+  npmDepsHash = "sha256-OUnppxKgBmTmzwc4VKuzcYQR7K3aLE3hTbl3zEPyr9Q=";
   __structuredAttrs = true;
 
   env = {
@@ -32,13 +32,6 @@ buildNpmPackage (finalAttrs: {
     rm .env.development
   '';
 
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    npm run test
-    runHook postCheck
-  '';
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e85402023569..839ad8b2b8d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7259,6 +7259,8 @@ with pkgs;
     enableAirplay2 = true;
   };
 
+  stalwart-webui = stalwart_0_16.webui;
+
   stalwart-webadmin = stalwart_0_15.webadmin;
   stalwart-spam-filter = stalwart_0_15.spam-filter;
 
