From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] corsair: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:50 +0000
Message-ID: <575218.patch.28de432e4ef0@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/28de432e4ef02063c338aab5c10efdba4600c0b3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corsair/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/co/corsair/package.nix

diff --git a/pkgs/by-name/co/corsair/package.nix b/pkgs/by-name/co/corsair/package.nix
new file mode 100644
index 000000000000..db1b82e4185f
--- /dev/null
+++ b/pkgs/by-name/co/corsair/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.corsair-scan
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b3c2909b44d..f72a624f532f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1236,8 +1236,6 @@ with pkgs;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
-  corsair = with python3Packages; toPythonApplication corsair-scan;
-
   inherit (cue) writeCueValidator;
 
   detect-secrets = with python3Packages; toPythonApplication detect-secrets;
