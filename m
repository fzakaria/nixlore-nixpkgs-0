From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtwebapp: fix `sourceRoot` for `fetchedSourceNameDefault = "full"`
Date: Tue, 23 Jun 2026 20:42:05 +0000
Message-ID: <534735.patch.1b4f0e5a1f2c@nixpkgs.nixlore.dev>
In-Reply-To: <534735@nixpkgs.nixlore.dev>
References: <534735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534735/commits/1b4f0e5a1f2cec72fdb52e32f5d7b7ccc1c11114
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the build fails on `master` as:

    $ nix build -f. qtwebapp --arg config ' { fetchedSourceNameDefault = "full"; }' -j1
    ...
       > unpacking source archive /nix/store/yi6b975bbh7zd7wj15dan247mkbhlg5x-QtWebApp-1.9.1-github-source
       > source root is source/QtWebApp
       > chmod: cannot access 'source/QtWebApp': No such file or directory

This happens because the `sourceRoot` hardcodes unpack source dir as
`source`. Let's derive it from `src` instead.
---
 pkgs/by-name/qt/qtwebapp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qt/qtwebapp/package.nix b/pkgs/by-name/qt/qtwebapp/package.nix
index c2f04ff5df82..52b17e7c0403 100644
--- a/pkgs/by-name/qt/qtwebapp/package.nix
+++ b/pkgs/by-name/qt/qtwebapp/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
-  sourceRoot = "source/QtWebApp";
+  sourceRoot = "${finalAttrs.src.name}/QtWebApp";
 
   postPatch = ''
     cat >>QtWebApp.pro <<EOF
