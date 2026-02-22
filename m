From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] recyclarr: fix syntax for example configuration
Date: Sun, 22 Feb 2026 21:41:32 +0000
Message-ID: <493140.patch.a4ade3df44b8@nixpkgs.nixlore.dev>
In-Reply-To: <493140@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140/commits/a4ade3df44b8b7d7f6044d09c9d10e27719cf0aa
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/recyclarr.nix | 16 ++++++++--------
 pkgs/by-name/re/recyclarr/package.nix     |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index 64ba66ba01bc..8ee6f3d53546 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -25,24 +25,24 @@ in
       type = format.type;
       default = { };
       example = {
-        sonarr = [
-          {
+        sonarr = {
+          sonarr-main = {
             instance_name = "main";
             base_url = "http://localhost:8989";
             api_key = {
               _secret = "/run/credentials/recyclarr.service/sonarr-api_key";
             };
-          }
-        ];
-        radarr = [
-          {
+          };
+        };
+        radarr = {
+          radarr-main = {
             instance_name = "main";
             base_url = "http://localhost:7878";
             api_key = {
               _secret = "/run/credentials/recyclarr.service/radarr-api_key";
             };
-          }
-        ];
+          };
+        };
       };
       description = ''
         Recyclarr YAML configuration as a Nix attribute set.
diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index 64a9b82ab7f9..3ed1871acf39 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -21,7 +21,7 @@ buildDotnetModule (finalAttrs: {
   projectFile = "Recyclarr.slnx";
   nugetDeps = ./deps.json;
 
-  prePatch = ''
+  postPatch = ''
     cat > src/Recyclarr.Core/GitVersionInformation.g.cs <<'EOF'
     public static class GitVersionInformation
     {
