From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc966DebianBinary: fix loongarch64-linux download
Date: Sun, 22 Nov 2026 06:03:12 +0000
Message-ID: <591604.patch.b7a42aae59f0@nixpkgs.nixlore.dev>
In-Reply-To: <591604@nixpkgs.nixlore.dev>
References: <591604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591604/commits/b7a42aae59f02adeb40eba436ba99a76bc0e7804
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.6.6-debian-binary.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
index 2cb73af4241e..594c200811c0 100644
--- a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
+++ b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
@@ -30,7 +30,10 @@ let
     loongarch64-linux = {
       toolPrefix = "loongarch64-linux-gnu-";
       src = {
-        url = "http://ftp.ports.debian.org/debian-ports/pool-loong64/main/g/ghc/ghc_9.6.6-4+b1_loong64.deb";
+        urls = [
+          "http://ftp.ports.debian.org/debian-ports/pool-loong64/main/g/ghc/ghc_9.6.6-4+b1_loong64.deb"
+          "https://snapshot.debian.org/archive/debian-ports/20250222T020536Z/pool-loong64/main/g/ghc/ghc_9.6.6-4+b1_loong64.deb"
+        ];
         sha256 = "f14b5e3c8e6bd233b5be8e72c369fea0644f2a804d7636f930c05b4abf77d57f";
       };
       exePathForLibraryCheck = null;
