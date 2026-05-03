From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] alps: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:42 +0000
Message-ID: <516135.patch.4c25d0eb91f4@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/4c25d0eb91f4f06747a39fc6274297c473a2ac2d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alps/package.nix b/pkgs/by-name/al/alps/package.nix
index bdefa56e2e5b..42c06e4651ff 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -35,7 +35,7 @@ buildGoModule {
   ];
 
   postPatch = ''
-    substituteInPlace plugin.go --replace "const PluginDir" "var PluginDir"
+    substituteInPlace plugin.go --replace-fail "const PluginDir" "var PluginDir"
   '';
 
   postInstall = ''
