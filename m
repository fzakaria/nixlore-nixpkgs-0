From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] pdfminer: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:08 +0000
Message-ID: <575218.patch.a7ad88c22332@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/a7ad88c22332d297d7a2b3422039746eb9f04631
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfminer/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfminer/package.nix

diff --git a/pkgs/by-name/pd/pdfminer/package.nix b/pkgs/by-name/pd/pdfminer/package.nix
new file mode 100644
index 000000000000..2e410a3235ed
--- /dev/null
+++ b/pkgs/by-name/pd/pdfminer/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.pdfminer-six
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01250a23d14a..ac07cd8b8947 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2392,8 +2392,6 @@ with pkgs;
     polkitSupport = true;
   };
 
-  pdfminer = with python3Packages; toPythonApplication pdfminer-six;
-
   pdsh = callPackage ../tools/networking/pdsh {
     rsh = true; # enable internal rsh implementation
     ssh = openssh;
