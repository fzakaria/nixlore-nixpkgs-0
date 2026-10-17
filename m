From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] easyocr: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:12 +0000
Message-ID: <575218.patch.b972e99c3fe9@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/b972e99c3fe9e02bffe86cdad8317b14199100d2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyocr/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ea/easyocr/package.nix

diff --git a/pkgs/by-name/ea/easyocr/package.nix b/pkgs/by-name/ea/easyocr/package.nix
new file mode 100644
index 000000000000..396d7ac34d7c
--- /dev/null
+++ b/pkgs/by-name/ea/easyocr/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.easyocr
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33945092f062..622dd225ae20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1396,8 +1396,6 @@ with pkgs;
 
   easycrypt-runtest = callPackage ../applications/science/logic/easycrypt/runtest.nix { };
 
-  easyocr = with python3.pkgs; toPythonApplication easyocr;
-
   espanso-wayland = espanso.override {
     x11Support = false;
     waylandSupport = !stdenv.hostPlatform.isDarwin;
