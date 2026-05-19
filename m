From: "cedric-star" <cdrc.wnsch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ap-visual-sorting: fix strictDeps and structuredAttrs
Date: Tue, 19 May 2026 15:05:34 +0000
Message-ID: <521973.patch.9a2105315168@nixpkgs.nixlore.dev>
In-Reply-To: <521973@nixpkgs.nixlore.dev>
References: <521973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521973/commits/9a2105315168a7bc3dd9e8abd3120fad384138f0
X-GitHub-Login: cedric-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/ap-visual-sorting/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ap/ap-visual-sorting/package.nix b/pkgs/by-name/ap/ap-visual-sorting/package.nix
index 353f8c376bb9..79e098214428 100644
--- a/pkgs/by-name/ap/ap-visual-sorting/package.nix
+++ b/pkgs/by-name/ap/ap-visual-sorting/package.nix
@@ -13,13 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cedric-star";
     repo = "ap-visual-sorting";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SPUfhQD4i04W3Om/qhcDGSs0/0qzv5EyijU43EovyZo="; # placeholder
+    hash = "sha256-DEIN-HASH-HIER=";
   };
 
-  buildInputs = [ raylib ];
+  __structuredAttrs = true; # NPV-166
+  strictDeps = true; # NPV-164
 
-  # Falls dein Makefile kein PREFIX/DESTDIR unterstützt:
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  buildInputs = [ raylib ];
 
   installPhase = ''
     runHook preInstall
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Visualize sorting algorithms written in C";
     homepage = "https://github.com/cedric-star/ap-visual-sorting";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ]; # deinen GitHub-Namen hier, nach PR
+    maintainers = [ ];
     mainProgram = "ap-visual-sorting";
-    platforms = lib.platforms.linux; # raylib hat Einschränkungen
+    platforms = lib.platforms.linux;
   };
-})
\ No newline at end of file
+})
