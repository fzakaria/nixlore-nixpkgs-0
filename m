From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] ytui-music: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:06:00 +0000
Message-ID: <591897.patch.0b23afca80a0@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/0b23afca80a02fb83e7fa11fb87784d2fb3cd7bf
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/yt/ytui-music/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
index d2c45c10e931..f40f43f4c197 100644
--- a/pkgs/by-name/yt/ytui-music/package.nix
+++ b/pkgs/by-name/yt/ytui-music/package.nix
@@ -75,7 +75,10 @@ rustPlatform.buildRustPackage {
       })
       (nix-update-script {
         # Updating `cargoHash`
-        extraArgs = [ "--version=skip" ];
+        extraArgs = [
+          "--version=skip"
+          "--no-src"
+        ];
       })
     ];
   };
