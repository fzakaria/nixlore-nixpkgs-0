From: "Jerry Starke" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: build against curl without HTTP/2
Date: Tue, 20 Oct 2026 05:35:37 +0000
Message-ID: <576246.patch.b07676d8c7d1@nixpkgs.nixlore.dev>
In-Reply-To: <576246@nixpkgs.nixlore.dev>
References: <576246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576246/commits/b07676d8c7d19cffa0135313c6e73cdbe1462c9e
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 9581a5122bd7..194ba7c2e383 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -49,6 +49,12 @@ let
       hash = "sha256-J4gz4rnydu8JlzqNC/OIoVoRcgeFd6B1Qboxu5drOKY=";
     };
   };
+
+  # Cemu's BOSS requests lead to a 403 error with Pretendo when curl negotiates HTTP/2.
+  # This makes games that rely on it fail to download their data.
+  # Example is Splatoon with the Rotation Schedules
+  # Workaround is to build against curl without HTTP/2 support until it's fixed upstream.
+  curl' = curl.override { http2Support = false; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cemu";
@@ -89,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     boost
     cubeb
-    curl
+    curl'
     fmt_9
     glm
     glslang
