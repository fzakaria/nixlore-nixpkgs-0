From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] nanoemoji: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:55 +0000
Message-ID: <575218.patch.752871d38c3a@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/752871d38c3aeb2b925cafef122ec04dbfc7f1cb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoemoji/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/na/nanoemoji/package.nix

diff --git a/pkgs/by-name/na/nanoemoji/package.nix b/pkgs/by-name/na/nanoemoji/package.nix
new file mode 100644
index 000000000000..625193f88cb8
--- /dev/null
+++ b/pkgs/by-name/na/nanoemoji/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.nanoemoji
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0594aacdd866..ca76c303d75b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2058,8 +2058,6 @@ with pkgs;
 
   mhonarc = perlPackages.MHonArc;
 
-  nanoemoji = with python3Packages; toPythonApplication nanoemoji;
-
   buildNavidromeGoPlugin = callPackage ../by-name/na/navidrome/plugins/build-go-plugin.nix { };
 
   buildNavidromeRustPlugin = callPackage ../by-name/na/navidrome/plugins/build-rust-plugin.nix { };
