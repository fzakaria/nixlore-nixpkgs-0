From: "Kevin Mehall" <km@kevinmehall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesnook: Fix .desktop file
Date: Fri, 21 Aug 2026 05:14:12 +0000
Message-ID: <554927.patch.11e94f7180f0@nixpkgs.nixlore.dev>
In-Reply-To: <554927@nixpkgs.nixlore.dev>
References: <554927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554927/commits/11e94f7180f0f92f7a195798c53f2e90ef657180
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index 0bba9228223e..9540beeca9f7 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -81,7 +81,7 @@ let
       install -Dm444 ${appimageContents}/notesnook.desktop -t $out/share/applications
       install -Dm444 ${appimageContents}/notesnook.png -t $out/share/icons
       substituteInPlace $out/share/applications/notesnook.desktop \
-        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+        --replace-fail 'Exec=AppRun %U' 'Exec=${pname}'
     '';
   };
 
