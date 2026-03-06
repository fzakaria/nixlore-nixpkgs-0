From: "viruz" <gustavomelati@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equibop: use electron 40
Date: Fri, 06 Mar 2026 08:58:13 +0000
Message-ID: <497140.patch.8bc750534250@nixpkgs.nixlore.dev>
In-Reply-To: <497140@nixpkgs.nixlore.dev>
References: <497140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497140/commits/8bc75053425055acad22035ec08bbdf1b699f5ae
X-GitHub-Login: Viruzaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes an issue with drag and drop on smithay https://github.com/Smithay/smithay/issues/1887
---
 pkgs/by-name/eq/equibop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 8d8df583b91b..afde1e52a6ea 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
-  electron,
+  electron_40,
   python3Packages,
   pipewire,
   libpulseaudio,
@@ -16,6 +16,9 @@
   withTTS ? true,
   withMiddleClickScroll ? false,
 }:
+let
+  electron = electron_40;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "equibop";
   version = "3.1.8";
