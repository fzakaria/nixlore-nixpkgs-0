From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] run-npush: use pname and version instead of name
Date: Tue, 11 Aug 2026 09:05:20 +0000
Message-ID: <551417.patch.6821d5f434cb@nixpkgs.nixlore.dev>
In-Reply-To: <551417@nixpkgs.nixlore.dev>
References: <551417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551417/commits/6821d5f434cb4243ead3e8bc5bab90d7c1ca5fb4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npush/run.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/npush/run.nix b/pkgs/by-name/np/npush/run.nix
index 0da93e880e38..9dcb411c4bf4 100644
--- a/pkgs/by-name/np/npush/run.nix
+++ b/pkgs/by-name/np/npush/run.nix
@@ -23,7 +23,8 @@ let
   '';
 in
 symlinkJoin {
-  name = "run-npush-${npush.version}";
+  pname = "run-npush";
+  inherit (npush) version;
 
   paths = [
     npush
