From: "Viena" <169875752+devnchill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] normcap: fix QT_QPA_PLATFORM
Date: Mon, 06 Apr 2026 01:20:42 +0000
Message-ID: <507133.patch.26e32306d92b@nixpkgs.nixlore.dev>
In-Reply-To: <507133@nixpkgs.nixlore.dev>
References: <507133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507133/commits/26e32306d92b078c8a790f3a19fb08643be0735d
X-GitHub-Login: devnchill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

earlier xcb was forced causing errors on mac os darwin. this commit
removes it so that it is automatically setup by QT .
---
 pkgs/by-name/no/normcap/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index e4d419d43f50..e6a3da9b82b4 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -70,7 +70,6 @@ ps.buildPythonApplication (finalAttrs: {
   preFixup = ''
     makeWrapperArgs+=(
       "''${qtWrapperArgs[@]}"
-      --set QT_QPA_PLATFORM xcb
       --prefix PATH : ${lib.makeBinPath wrapperDeps}
     )
   ''
