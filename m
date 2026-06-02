From: "Jonas Bewig" <jomosoto@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight: Fix patches for version 4.20
Date: Tue, 02 Jun 2026 16:58:51 +0000
Message-ID: <527210.patch.e7797787b85b@nixpkgs.nixlore.dev>
In-Reply-To: <527210@nixpkgs.nixlore.dev>
References: <527210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527210/commits/e7797787b85b535ee151aa07fe5e7e21e9a05fc8
X-GitHub-Login: Jomosoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shellscript-crash-fix patch is already included upstream in version 4.20
---
 pkgs/tools/text/highlight/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index 6caa61b1e596..d5344df00b9e 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -25,14 +25,6 @@ let
       hash = "sha256-fMIyMR9RA60hdy1eniJkvLHK+WJPuVehWMyS9Lt6iQ4=";
     };
 
-    patches = [
-      (fetchpatch {
-        name = "shellscript-crash-fix.patch";
-        url = "https://gitlab.com/saalen/highlight/-/commit/2c0e95290fe7ca26185851f38ac205d81e4b7015.patch";
-        hash = "sha256-aan2s7wKzBO/QbK+Q+Zq1RiyFORJjEYDcscjCAxMJg8=";
-      })
-    ];
-
     enableParallelBuilding = true;
 
     nativeBuildInputs = [
