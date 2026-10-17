From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] py3dtiles: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:07 +0000
Message-ID: <575218.patch.47112d7027da@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/47112d7027daa6fa2fb2f04a8efb8f70e4725532
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/py3dtiles/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/py/py3dtiles/package.nix

diff --git a/pkgs/by-name/py/py3dtiles/package.nix b/pkgs/by-name/py/py3dtiles/package.nix
new file mode 100644
index 000000000000..a6bc46b74e41
--- /dev/null
+++ b/pkgs/by-name/py/py3dtiles/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.py3dtiles
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04db530da697..01250a23d14a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2385,8 +2385,6 @@ with pkgs;
 
   pulumiPackages = recurseIntoAttrs pulumi.pkgs;
 
-  py3dtiles = with python3Packages; toPythonApplication py3dtiles;
-
   patch = gnupatch;
 
   pcscliteWithPolkit = pcsclite.override {
