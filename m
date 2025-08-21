From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbill: fix build on darwin; test that binary exists
Date: Thu, 21 Aug 2025 03:18:39 +0000
Message-ID: <435464.patch.90e377d0f78c@nixpkgs.nixlore.dev>
In-Reply-To: <435464@nixpkgs.nixlore.dev>
References: <435464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435464/commits/90e377d0f78c01af9715fcd5f263539b8d40fe24
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbill/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
index 0663503c3162..ac0711f07820 100644
--- a/pkgs/by-name/xb/xbill/package.nix
+++ b/pkgs/by-name/xb/xbill/package.nix
@@ -62,10 +62,17 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  makeFlags = "-B";
+
   postInstall = ''
     install -Dm644 pixmaps/icon.xpm $out/share/pixmaps/xbill.xpm
   '';
 
+  doInstallCheck = true;
+  postInstallCheck = ''
+    $out/bin/xbill --version
+  '';
+
   meta = {
     description = "Protect a computer network from getting infected";
     homepage = "http://www.xbill.org/";
