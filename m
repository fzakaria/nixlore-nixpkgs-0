From: "Daniel Josua Fuchs" <daniel@f31.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: add missing qt6.qtwebchannel to buildInputs
Date: Sat, 28 Feb 2026 21:43:25 +0000
Message-ID: <495319.patch.2a4cfcf37d4c@nixpkgs.nixlore.dev>
In-Reply-To: <495319@nixpkgs.nixlore.dev>
References: <495319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495319/commits/2a4cfcf37d4c16c7c3fe19c36bb39edbc7d3f1fb
X-GitHub-Login: fuchsi3010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, anki fails at runtime:
  ImportError: libQt6WebChannel.so.6: cannot open shared object file

The PyQt6.QtWebChannel module requires libQt6WebChannel.so.6 which
is provided by qt6.qtwebchannel.
---
 pkgs/by-name/an/anki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 1dafd7009ea7..507c701029e0 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -153,6 +153,7 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [
     qt6.qtbase
     qt6.qtsvg
+    qt6.qtwebchannel
     qt6.qtwebengine
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
