From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domino-chain: fix build with boost 1.89
Date: Fri, 10 Apr 2026 19:13:31 +0000
Message-ID: <508717.patch.bce91a286cbe@nixpkgs.nixlore.dev>
In-Reply-To: <508717@nixpkgs.nixlore.dev>
References: <508717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508717/commits/bce91a286cbedf86a6de5201d32c5c35514a0941
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/domino-chain/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/domino-chain/package.nix b/pkgs/by-name/do/domino-chain/package.nix
index 4d0ced53f0f1..d3398b782f39 100644
--- a/pkgs/by-name/do/domino-chain/package.nix
+++ b/pkgs/by-name/do/domino-chain/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-warn /usr/share/fonts/truetype/freefont/ ${freefont_ttf}/share/fonts/truetype/
     substituteInPlace src/domino-chain/screen.cpp \
       --replace-fail /usr/share/fonts/truetype/freefont/ ${freefont_ttf}/share/fonts/truetype/
+    substituteInPlace Makefile \
+      --replace-fail "LIBS += -lboost_system\$(BOOST_TAGS)" ""
   '';
 
   nativeBuildInputs = [
