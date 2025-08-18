From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isort: migrate to by-name
Date: Mon, 18 Aug 2025 02:49:33 +0000
Message-ID: <434619.patch.5fa20408063b@nixpkgs.nixlore.dev>
In-Reply-To: <434619@nixpkgs.nixlore.dev>
References: <434619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434619/commits/5fa20408063b10265fd881f325af37cdaef1e9cc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/is/isort/package.nix | 1 +
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/is/isort/package.nix

diff --git a/pkgs/by-name/is/isort/package.nix b/pkgs/by-name/is/isort/package.nix
new file mode 100644
index 000000000000..6515b6abb20e
--- /dev/null
+++ b/pkgs/by-name/is/isort/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication isort
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10eb1c12d1ae..263a7bc16c6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8300,8 +8300,6 @@ with pkgs;
 
   isoimagewriter = libsForQt5.callPackage ../tools/misc/isoimagewriter { };
 
-  isort = with python3Packages; toPythonApplication isort;
-
   isso = callPackage ../servers/isso {
     nodejs = nodejs_20;
   };
