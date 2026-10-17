From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] nsz: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:21 +0000
Message-ID: <575218.patch.e1c178e1c1c3@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/e1c178e1c1c3069e2ab4c13044a5e9895a7f45cf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsz/package.nix | 1 +
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ns/nsz/package.nix

diff --git a/pkgs/by-name/ns/nsz/package.nix b/pkgs/by-name/ns/nsz/package.nix
new file mode 100644
index 000000000000..5eeb57c33094
--- /dev/null
+++ b/pkgs/by-name/ns/nsz/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.nsz
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 335363bded24..8762d8739b9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1498,8 +1498,6 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  nsz = with python3.pkgs; toPythonApplication nsz;
-
   ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
