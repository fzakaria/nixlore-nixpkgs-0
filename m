From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: add missing deps to buildInputs
Date: Tue, 24 Feb 2026 09:15:18 +0000
Message-ID: <493604.patch.f0d576a127e7@nixpkgs.nixlore.dev>
In-Reply-To: <493604@nixpkgs.nixlore.dev>
References: <493604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493604/commits/f0d576a127e78044495c0758613bc5fdd053ed23
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build broke because the test phase was missing QT Web Channel and QT
Web Engine. These are indeed not listed as dependencies of Anki, nor are
these dependencies new so I am not sure how it broke.
---
 pkgs/by-name/an/anki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 47320e73468a..1dafd7009ea7 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -153,6 +153,7 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [
     qt6.qtbase
     qt6.qtsvg
+    qt6.qtwebengine
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
 
