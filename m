From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xterm: make Bash detectable by `patchShebangs`
Date: Sun, 01 Feb 2026 17:39:51 +0000
Message-ID: <485982.patch.d0346dd9be75@nixpkgs.nixlore.dev>
In-Reply-To: <485982@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982/commits/d0346dd9be7568b7ffbfb2770c1791a272d57405
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uxterm`s and `koi8xterm`s shebangs weren't originally patched
---
 pkgs/by-name/xt/xterm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 0afbbd0735d0..83f59af12261 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation rec {
     freetype
     libxft
     luit
+    # for `patchShebangs`
+    bashNonInteractive
   ];
 
   configureFlags = [
