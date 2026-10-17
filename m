From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] coconut: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:49 +0000
Message-ID: <575218.patch.76231ec45e99@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/76231ec45e99506fffda86e1a39cfe0f2a9f0b84
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coconut/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/co/coconut/package.nix

diff --git a/pkgs/by-name/co/coconut/package.nix b/pkgs/by-name/co/coconut/package.nix
new file mode 100644
index 000000000000..d22398d7a4e2
--- /dev/null
+++ b/pkgs/by-name/co/coconut/package.nix
@@ -0,0 +1 @@
+{ python312Packages }: python312Packages.toPythonApplication python312Packages.coconut
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3ebdba237b0..8b3c2909b44d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1236,8 +1236,6 @@ with pkgs;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
-  coconut = with python312Packages; toPythonApplication coconut;
-
   corsair = with python3Packages; toPythonApplication corsair-scan;
 
   inherit (cue) writeCueValidator;
