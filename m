From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] iocextract: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:46 +0000
Message-ID: <575218.patch.6f6061cfe603@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/6f6061cfe60306b71d7c856dad785e2aa6dd5276
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iocextract/package.nix | 1 +
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/io/iocextract/package.nix

diff --git a/pkgs/by-name/io/iocextract/package.nix b/pkgs/by-name/io/iocextract/package.nix
new file mode 100644
index 000000000000..44606a7bb4d6
--- /dev/null
+++ b/pkgs/by-name/io/iocextract/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.iocextract
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7f68bbb4145..25157bab0b27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1979,8 +1979,6 @@ with pkgs;
 
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
-  iocextract = with python3Packages; toPythonApplication iocextract;
-
   iocsearcher = with python3Packages; toPythonApplication iocsearcher;
 
   iperf = iperf3;
