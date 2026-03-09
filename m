From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkle: skip pre-releases on update script
Date: Mon, 09 Mar 2026 02:17:35 +0000
Message-ID: <498097.patch.7bee48813425@nixpkgs.nixlore.dev>
In-Reply-To: <498097@nixpkgs.nixlore.dev>
References: <498097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498097/commits/7bee488134254059bc1e1c78728d8bad4ab8fe23
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index c95d5706a57d..3fdca51b126f 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -136,7 +136,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     description = "Another Mihomo GUI";
