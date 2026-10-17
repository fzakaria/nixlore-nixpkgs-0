From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] iocsearcher: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:47 +0000
Message-ID: <575218.patch.c5d23feaae59@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/c5d23feaae59321bf304317ee4c2c7a5b2d1ee45
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iocsearcher/package.nix | 1 +
 pkgs/top-level/all-packages.nix         | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/io/iocsearcher/package.nix

diff --git a/pkgs/by-name/io/iocsearcher/package.nix b/pkgs/by-name/io/iocsearcher/package.nix
new file mode 100644
index 000000000000..18762a55b136
--- /dev/null
+++ b/pkgs/by-name/io/iocsearcher/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.iocsearcher
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25157bab0b27..914087c580df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1979,8 +1979,6 @@ with pkgs;
 
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
-  iocsearcher = with python3Packages; toPythonApplication iocsearcher;
-
   iperf = iperf3;
 
   i-pi = with python3Packages; toPythonApplication i-pi;
