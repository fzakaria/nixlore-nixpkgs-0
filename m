From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] caddy: Add finalAttrs
Date: Mon, 24 Nov 2025 16:53:02 +0000
Message-ID: <464626.patch.9449efacb17a@nixpkgs.nixlore.dev>
In-Reply-To: <464626@nixpkgs.nixlore.dev>
References: <464626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464626/commits/9449efacb17ade603ebfd464db26fa1aac022bb9
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
