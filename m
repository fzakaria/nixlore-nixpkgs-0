From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nth: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:03 +0000
Message-ID: <575218.patch.9f0d3a76270b@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/9f0d3a76270bf806596c4224e0b161cdf031a8a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/nth/package.nix | 1 +
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/nt/nth/package.nix

diff --git a/pkgs/by-name/nt/nth/package.nix b/pkgs/by-name/nt/nth/package.nix
new file mode 100644
index 000000000000..9a22604de41b
--- /dev/null
+++ b/pkgs/by-name/nt/nth/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.name-that-hash
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4c5629f7a0d..58810289a492 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2266,8 +2266,6 @@ with pkgs;
     nomad_2_0
     ;
 
-  nth = with python3Packages; toPythonApplication name-that-hash;
-
   nvchecker =
     with python3Packages;
     toPythonApplication (
