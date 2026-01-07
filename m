From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: 2.2.15 -> 2.2.16
Date: Wed, 07 Jan 2026 17:58:28 +0000
Message-ID: <477817.patch.ebd8235a5beb@nixpkgs.nixlore.dev>
In-Reply-To: <477817@nixpkgs.nixlore.dev>
References: <477817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477817/commits/ebd8235a5beba626fb18e4831abd5ee89f526a65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b39e8e0f2621d94fd37a9334d51dc6a3a3f6fe65)
---
 pkgs/by-name/mi/miniflux/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
index 255ce0237210..7b81e7baeebc 100644
--- a/pkgs/by-name/mi/miniflux/package.nix
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -9,20 +9,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "miniflux";
-  version = "2.2.15";
+  version = "2.2.16";
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "v2";
     tag = finalAttrs.version;
-    hash = "sha256-19i+TeBcPnI1Gfpf81gHE9sLvytsS4x1A5XU8oD7YIU=";
+    hash = "sha256-mJ0FgoTm/SzS/T6xcLk232Xs3TgaDQahib4BeWzNfAk=";
   };
 
   vendorHash = "sha256-XrTmXAUABlTQaA3Z0vU0HQW5Q1e/Yg6yq690oZH8M+A=";
 
   nativeBuildInputs = [ installShellFiles ];
 
-  checkFlags = [ "-skip=TestClient" ]; # skip client tests as they require network access
+  # skip tests that require network access
+  checkFlags = [
+    "-skip=TestClient"
+    "-skip=TestResolvesToPrivateIP"
+  ];
 
   ldflags = [
     "-s"
