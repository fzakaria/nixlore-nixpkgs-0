From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] jello: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:50 +0000
Message-ID: <575218.patch.3e94af77ba97@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/3e94af77ba97d85b4a076382cad086a7c9608668
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jello/package.nix | 1 +
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/je/jello/package.nix

diff --git a/pkgs/by-name/je/jello/package.nix b/pkgs/by-name/je/jello/package.nix
new file mode 100644
index 000000000000..60bb2af93200
--- /dev/null
+++ b/pkgs/by-name/je/jello/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.jello
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaf58ae3a136..d4a59d9edf7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2002,8 +2002,6 @@ with pkgs;
     usePulseaudio = true;
   };
 
-  jello = with python3Packages; toPythonApplication jello;
-
   jl = haskellPackages.jl;
 
   jpylyzer = with python3Packages; toPythonApplication jpylyzer;
