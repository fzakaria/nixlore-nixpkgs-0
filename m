From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-away: use buildGo125Module
Date: Mon, 13 Apr 2026 19:48:51 +0000
Message-ID: <509695.patch.4b065c03d865@nixpkgs.nixlore.dev>
In-Reply-To: <509695@nixpkgs.nixlore.dev>
References: <509695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509695/commits/4b065c03d8650f6e2304d58845c68d06bd0faf4a
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-away/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
index 55b31be7e04b..1336e28df751 100644
--- a/pkgs/by-name/go/go-away/package.nix
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
-  buildGoModule,
+  # tinygo currently only supports Go <=1.25
+  buildGo125Module,
   fetchFromGitea,
   nix-update-script,
 
@@ -13,7 +14,7 @@
   tinygo,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo125Module (finalAttrs: {
   pname = "go-away";
   version = "0.7.0";
 
