From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapVdr: use pname and version instead of name
Date: Tue, 11 Aug 2026 08:15:06 +0000
Message-ID: <551390.patch.5747f8e44e7c@nixpkgs.nixlore.dev>
In-Reply-To: <551390@nixpkgs.nixlore.dev>
References: <551390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551390/commits/5747f8e44e7cca7e7652cf52e20817fa1353c6a1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vdr/wrapper.nix b/pkgs/applications/video/vdr/wrapper.nix
index 7c57fc5098f3..a52fc0eedce1 100644
--- a/pkgs/applications/video/vdr/wrapper.nix
+++ b/pkgs/applications/video/vdr/wrapper.nix
@@ -13,8 +13,8 @@ let
 
 in
 symlinkJoin {
-
-  name = "vdr-with-plugins-${lib.getVersion vdr}";
+  pname = "vdr-with-plugins";
+  inherit (vdr) version;
 
   paths = [ vdr ] ++ plugins;
 
