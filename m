From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] hocr-tools: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:14 +0000
Message-ID: <575218.patch.c86cd209eb50@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/c86cd209eb50d302a00a1e4d96eb9b312d8010a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hocr-tools/package.nix | 1 +
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ho/hocr-tools/package.nix

diff --git a/pkgs/by-name/ho/hocr-tools/package.nix b/pkgs/by-name/ho/hocr-tools/package.nix
new file mode 100644
index 000000000000..f1f5048072ff
--- /dev/null
+++ b/pkgs/by-name/ho/hocr-tools/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.hocr-tools
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b45454803576..54c82e498e9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1443,8 +1443,6 @@ with pkgs;
 
   ghidra-bin = callPackage ../tools/security/ghidra { };
 
-  hocr-tools = with python3Packages; toPythonApplication hocr-tools;
-
   hypr = callPackage ../applications/window-managers/hyprwm/hypr {
     cairo = cairo.override { xcbSupport = true; };
   };
