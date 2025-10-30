From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homebridge-config-ui-x: fix meta.mainProgram
Date: Thu, 30 Oct 2025 14:45:02 +0000
Message-ID: <457005.patch.9e595e99b828@nixpkgs.nixlore.dev>
In-Reply-To: <457005@nixpkgs.nixlore.dev>
References: <457005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457005/commits/9e595e99b828ec0eb1f1ed1ce15b4d58f179f757
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$out/bin currently contains only this executable.

ref: https://github.com/homebridge/homebridge-config-ui-x/blob/v5.6.0/package.json#L54-L56
---
 pkgs/by-name/ho/homebridge-config-ui-x/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
index 7f5ec18f49ea..d2546ae30c22 100644
--- a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
+++ b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
@@ -64,7 +64,7 @@ buildNpmPackage (finalAttrs: {
     description = "Configure Homebridge, monitor and backup from a browser";
     homepage = "https://github.com/homebridge/homebridge-config-ui-x";
     license = lib.licenses.mit;
-    mainProgram = "homebridge-config-ui-x";
+    mainProgram = "hb-service";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ fmoda3 ];
     # Works on darwin when not in sandbox because it downloads a prebuilt binary
