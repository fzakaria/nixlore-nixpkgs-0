From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tiv: remove with lib
Date: Wed, 10 Sep 2025 12:45:22 +0000
Message-ID: <441755.patch.8168908b793a@nixpkgs.nixlore.dev>
In-Reply-To: <441755@nixpkgs.nixlore.dev>
References: <441755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441755/commits/8168908b793a0545f95a7b3fb2856fd93b8d8971
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tiv/package.nix b/pkgs/by-name/ti/tiv/package.nix
index 6f1b986d749b..5d474c66039d 100644
--- a/pkgs/by-name/ti/tiv/package.nix
+++ b/pkgs/by-name/ti/tiv/package.nix
@@ -28,12 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ imagemagick ]}
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/stefanhaustein/TerminalImageViewer";
     description = "Small C++ program to display images in a (modern) terminal using RGB ANSI codes and unicode block graphics characters";
     mainProgram = "tiv";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ magnetophon ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ magnetophon ];
     platforms = [ "x86_64-linux" ];
   };
 })
