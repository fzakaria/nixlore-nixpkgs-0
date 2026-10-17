From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] jc: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:49 +0000
Message-ID: <575218.patch.2f0dc65aaab4@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/2f0dc65aaab4670e19986e03065ae75b7ec2f8d6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jc/package.nix  | 1 +
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/jc/jc/package.nix

diff --git a/pkgs/by-name/jc/jc/package.nix b/pkgs/by-name/jc/jc/package.nix
new file mode 100644
index 000000000000..a975607e14e5
--- /dev/null
+++ b/pkgs/by-name/jc/jc/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.jc
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c20e3c4c7a04..aaf58ae3a136 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2002,8 +2002,6 @@ with pkgs;
     usePulseaudio = true;
   };
 
-  jc = with python3Packages; toPythonApplication jc;
-
   jello = with python3Packages; toPythonApplication jello;
 
   jl = haskellPackages.jl;
