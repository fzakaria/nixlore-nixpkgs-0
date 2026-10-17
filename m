From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] fontbakery: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:32 +0000
Message-ID: <575218.patch.c3a88ca27d59@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/c3a88ca27d5952b3c61c4b675b5a73d2ac768c6b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontbakery/package.nix | 1 +
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fo/fontbakery/package.nix

diff --git a/pkgs/by-name/fo/fontbakery/package.nix b/pkgs/by-name/fo/fontbakery/package.nix
new file mode 100644
index 000000000000..16924768d24a
--- /dev/null
+++ b/pkgs/by-name/fo/fontbakery/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.fontbakery
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31214fd75e34..bd9c00b9f41f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -954,8 +954,6 @@ with pkgs;
     enableWsi = true;
   };
 
-  fontbakery = with python3Packages; toPythonApplication fontbakery;
-
   genealogos-api = genealogos-cli.override {
     crate = "api";
   };
