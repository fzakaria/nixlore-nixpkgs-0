From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] garage: enable on darwin
Date: Mon, 09 Nov 2026 10:00:30 +0000
Message-ID: <585360.patch.7b783ac324cd@nixpkgs.nixlore.dev>
In-Reply-To: <585360@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360/commits/7b783ac324cd64c06b29f23334c6bbf55473d532
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/filesystems/garage/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 7e66cc8a9a7f..bd56ce2bf676 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -54,6 +54,8 @@ let
         cacert
       ];
 
+      __darwinAllowLocalNetworking = true;
+
       env = {
         SODIUM_USE_PKG_CONFIG = true;
         LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
@@ -111,7 +113,7 @@ let
         knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
         inherit broken;
         mainProgram = "garage";
-        platforms = lib.platforms.linux;
+        platforms = lib.platforms.linux ++ lib.platforms.darwin;
       };
     };
 in
