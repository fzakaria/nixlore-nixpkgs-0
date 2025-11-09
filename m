From: "CactiChameleon9" <51231053+CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingu: 0.0.5 -> 0.0.6 (forked)
Date: Sun, 09 Nov 2025 21:21:37 +0000
Message-ID: <460161.patch.efa634306d2c@nixpkgs.nixlore.dev>
In-Reply-To: <460161@nixpkgs.nixlore.dev>
References: <460161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460161/commits/efa634306d2cb572b5d90d1822d6a103141104d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5761e3145526e17357667ff631c63c897516a360)
---
 pkgs/by-name/pi/pingu/package.nix | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pi/pingu/package.nix b/pkgs/by-name/pi/pingu/package.nix
index c5778b735bf4..5df2c28bc3bd 100644
--- a/pkgs/by-name/pi/pingu/package.nix
+++ b/pkgs/by-name/pi/pingu/package.nix
@@ -6,25 +6,37 @@
 
 buildGoModule rec {
   pname = "pingu";
-  version = "0.0.5";
+  version = "0.0.6";
 
   src = fetchFromGitHub {
-    owner = "sheepla";
+    owner = "CactiChameleon9";
     repo = "pingu";
     rev = "v${version}";
-    sha256 = "sha256-iAHj6/qaZgpTfrUZZ9qdsjiNMJ2zH0CzhR4TVSC9oLE=";
+    sha256 = "sha256-pXC/y+piLhSWIcJ1/+UaC3sjHPKG3XvTuHzWENsXME0=";
+    # Get values that require us to use git, then delete .git
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      git rev-parse --short HEAD > ldflags_revision
+      find . -type d -name .git -print0 | xargs -0 rm -rf
+    '';
   };
 
-  vendorHash = "sha256-xn6la6E0C5QASXxNee1Py/rBs4ls9X/ePeg4Q1e2UyU=";
+  vendorHash = "sha256-8d0pKweumnJH49HSBCfEF8cwEXLGMAk2WbhS10T/Cmc=";
+  ldflags = [
+    "-w"
+    "-s"
+    "-X main.appVersion=${version}"
+  ];
+  preBuild = ''
+    ldflags+=" -X main.appRevision=$(cat ldflags_revision)"
+  '';
 
   meta = with lib; {
     description = "Ping command implementation in Go but with colorful output and pingu ascii art";
-    homepage = "https://github.com/sheepla/pingu/";
+    homepage = "https://github.com/CactiChameleon9/pingu/";
     license = licenses.mit;
     maintainers = with maintainers; [ CactiChameleon9 ];
     mainProgram = "pingu";
-    # Doesn't build with Go toolchain >1.22, build error:
-    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'.
-    broken = true;
   };
 }
