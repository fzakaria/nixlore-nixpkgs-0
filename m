From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notable: cleanup
Date: Thu, 18 Jun 2026 04:49:35 +0000
Message-ID: <532875.patch.ed5a53fa5445@nixpkgs.nixlore.dev>
In-Reply-To: <532875@nixpkgs.nixlore.dev>
References: <532875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532875/commits/ed5a53fa5445cd31bc0c309e941c9b7e330a2615
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/notable/package.nix b/pkgs/by-name/no/notable/package.nix
index e838214dd216..cc51bd55e874 100644
--- a/pkgs/by-name/no/notable/package.nix
+++ b/pkgs/by-name/no/notable/package.nix
@@ -19,7 +19,7 @@ let
     inherit pname version src;
   };
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
 
   inherit pname version src;
 
@@ -43,8 +43,8 @@ appimageTools.wrapType2 rec {
     install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/notable.png \
       $out/share/icons/notable.png
     substituteInPlace $out/share/applications/notable.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    wrapProgram "$out/bin/${pname}" \
+      --replace-fail 'Exec=AppRun' 'Exec=notable'
+    wrapProgram "$out/bin/notable" \
       --add-flags "--disable-seccomp-filter-sandbox"
   '';
 
