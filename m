From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardopc: fix build with gcc 15
Date: Wed, 18 Mar 2026 08:17:27 +0000
Message-ID: <500958.patch.7d6656fa54be@nixpkgs.nixlore.dev>
In-Reply-To: <500958@nixpkgs.nixlore.dev>
References: <500958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500958/commits/7d6656fa54be82404c60af1b16cb1112b1d9f740
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardopc/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ar/ardopc/package.nix b/pkgs/by-name/ar/ardopc/package.nix
index eb7ce91710ea..04e0d26530cf 100644
--- a/pkgs/by-name/ar/ardopc/package.nix
+++ b/pkgs/by-name/ar/ardopc/package.nix
@@ -22,6 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/ARDOPC";
 
+  postPatch = ''
+    substituteInPlace pktSession.c \
+      --replace-fail 'VOID L2SENDCOMMAND();' 'VOID L2SENDCOMMAND(struct _LINKTABLE * LINK, int CMD);' \
+      --replace-fail 'VOID CONNECTFAILED();' 'VOID CONNECTFAILED(struct _LINKTABLE * LINK);'
+    substituteInPlace ARDOPC.h \
+      --replace-fail 'BOOL CheckForPktData();' 'BOOL CheckForPktData(int Channel);'
+    substituteInPlace ALSASound.c \
+      --replace-fail 'void InitSound(BOOL Quiet)' 'void InitSound()'
+    substituteInPlace ARQ.c \
+      --replace-fail 'SendData(FALSE);' 'SendData();'
+    substituteInPlace Modulate.c \
+      --replace-fail 'SoundFlush(Number);' 'SoundFlush();'
+  '';
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
