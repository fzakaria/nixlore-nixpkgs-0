From: "Kira Sokolova" <Kyra256@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koreader: install icon
Date: Sat, 27 Jun 2026 17:45:31 +0000
Message-ID: <536082.patch.abc5fb339d07@nixpkgs.nixlore.dev>
In-Reply-To: <536082@nixpkgs.nixlore.dev>
References: <536082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536082/commits/abc5fb339d0759c62cf80848f0003852bb059bea
X-GitHub-Login: kirasok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- installs KOReader icon into `share/icons`
---
 pkgs/by-name/ko/koreader/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix
index b107abda4212..915e3855fabc 100644
--- a/pkgs/by-name/ko/koreader/package.nix
+++ b/pkgs/by-name/ko/koreader/package.nix
@@ -101,6 +101,10 @@ stdenv.mkDerivation {
   + ''
     cp -r ${src_repo}/resources/fonts/* $out/lib/koreader/fonts/
   ''
+  # Install icon
+  + ''
+    install -Dm444 ${src_repo}/resources/koreader.svg $out/share/icons/hicolor/scalable/apps/koreader.svg
+  ''
   # Remove broken symlinks
   + ''
     find $out -xtype l -print -delete
