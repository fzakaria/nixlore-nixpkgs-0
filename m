From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] caddy: Add finalAttrs
Date: Tue, 25 Nov 2025 15:14:07 +0000
Message-ID: <464956.patch.b741d90719ca@nixpkgs.nixlore.dev>
In-Reply-To: <464956@nixpkgs.nixlore.dev>
References: <464956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464956/commits/b741d90719ca725d1c5d8c674f80c320fbd23adb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9449efacb17ade603ebfd464db26fa1aac022bb9)
---
 pkgs/by-name/ca/caddy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 28eca35284a2..2c071a475f60 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -19,14 +19,14 @@ let
     hash = "sha256-D1qI7TDJpSvtgpo1FsPZk6mpqRvRharFZ8soI7Mn3RE=";
   };
 in
-buildGo125Module {
+buildGo125Module (finalAttrs: {
   pname = "caddy";
   inherit version;
 
   src = fetchFromGitHub {
     owner = "caddyserver";
     repo = "caddy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-KvikafRYPFZ0xCXqDdji1rxlkThEDEOHycK8GP5e8vk=";
   };
 
@@ -35,7 +35,7 @@ buildGo125Module {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/caddyserver/caddy/v2.CustomVersion=${version}"
+    "-X github.com/caddyserver/caddy/v2.CustomVersion=${finalAttrs.version}"
   ];
 
   # matches upstream since v2.8.0
@@ -99,4 +99,4 @@ buildGo125Module {
       ryan4yin
     ];
   };
-}
+})
