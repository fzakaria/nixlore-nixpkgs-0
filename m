From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] pyinfra: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:11 +0000
Message-ID: <575218.patch.931520c3465f@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/931520c3465fd389c6552eff0f3bd040688b0f69
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyinfra/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/py/pyinfra/package.nix

diff --git a/pkgs/by-name/py/pyinfra/package.nix b/pkgs/by-name/py/pyinfra/package.nix
new file mode 100644
index 000000000000..604daea5e02f
--- /dev/null
+++ b/pkgs/by-name/py/pyinfra/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.pyinfra
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b70eeff2121..8991470409a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2443,8 +2443,6 @@ with pkgs;
 
   po4a = perlPackages.Po4a;
 
-  pyinfra = with python3Packages; toPythonApplication pyinfra;
-
   pylint = with python3Packages; toPythonApplication pylint;
 
   pyocd = with python3Packages; toPythonApplication pyocd;
