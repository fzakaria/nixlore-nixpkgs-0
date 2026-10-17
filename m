From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] beautysh: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:58 +0000
Message-ID: <575218.patch.84e9e15db114@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/84e9e15db114fd665535c9c3513390ad2dd2ef39
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beautysh/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/be/beautysh/package.nix

diff --git a/pkgs/by-name/be/beautysh/package.nix b/pkgs/by-name/be/beautysh/package.nix
new file mode 100644
index 000000000000..d45d779a0747
--- /dev/null
+++ b/pkgs/by-name/be/beautysh/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.beautysh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88cb6e071984..11e5d14b506d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1293,8 +1293,6 @@ with pkgs;
 
   bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));
 
-  beautysh = with python3.pkgs; toPythonApplication beautysh;
-
   inherit (callPackages ../misc/logging/beats/7.x.nix { })
     auditbeat7
     filebeat7
