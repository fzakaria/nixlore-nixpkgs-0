From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] pycflow2dot: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:10 +0000
Message-ID: <575218.patch.458e465d0d94@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/458e465d0d9451cb674304788885edbce1870613
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pycflow2dot/package.nix | 1 +
 pkgs/top-level/all-packages.nix         | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/py/pycflow2dot/package.nix

diff --git a/pkgs/by-name/py/pycflow2dot/package.nix b/pkgs/by-name/py/pycflow2dot/package.nix
new file mode 100644
index 000000000000..03c7635ef173
--- /dev/null
+++ b/pkgs/by-name/py/pycflow2dot/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.pycflow2dot
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4beb3a5733a..8b70eeff2121 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2443,8 +2443,6 @@ with pkgs;
 
   po4a = perlPackages.Po4a;
 
-  pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
-
   pyinfra = with python3Packages; toPythonApplication pyinfra;
 
   pylint = with python3Packages; toPythonApplication pylint;
