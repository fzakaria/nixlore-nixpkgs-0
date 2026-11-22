From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] letos: fix startup failure
Date: Sun, 22 Nov 2026 14:29:27 +0000
Message-ID: <591749.patch.bdead435f437@nixpkgs.nixlore.dev>
In-Reply-To: <591749@nixpkgs.nixlore.dev>
References: <591749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591749/commits/bdead435f437a9a9ac6b6e1a011814584ecf0e83
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add qt6.qttools to buildInputs to fix this startup failure:

  $ letos
  letos: error while loading shared libraries: libQt6UiTools.so.6: cannot open shared object file: No such file or directory
  [...exited with non-zero status...]
---
 pkgs/by-name/le/letos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/letos/package.nix b/pkgs/by-name/le/letos/package.nix
index ba61415b2174..d598fdb5bcef 100644
--- a/pkgs/by-name/le/letos/package.nix
+++ b/pkgs/by-name/le/letos/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtsvg
+    qt6.qttools
     qt6.qtwayland
     sqlite
   ];
