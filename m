From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsokoban: fix build with gcc15
Date: Sat, 18 Apr 2026 17:26:42 +0000
Message-ID: <511189.patch.11badd73eeba@nixpkgs.nixlore.dev>
In-Reply-To: <511189@nixpkgs.nixlore.dev>
References: <511189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511189/commits/11badd73eeba0ebd13d4a8dfe1fbd83da080c4f5
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsokoban/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xs/xsokoban/package.nix b/pkgs/by-name/xs/xsokoban/package.nix
index 905e0c9d2eab..50c9f49cb7ad 100644
--- a/pkgs/by-name/xs/xsokoban/package.nix
+++ b/pkgs/by-name/xs/xsokoban/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     sed -e 's/getline/my_getline/' -i score.c
     sed -e 's/getpass/my_getpass/' -i externs.h display.c
+    # gcc15
+    sed -e 's/Score(_false_)/Score()/g' -i main.c
 
     chmod a+rw config.h
     cat >>config.h <<EOF
