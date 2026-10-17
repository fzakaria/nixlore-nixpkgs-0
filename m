From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] gibberish-detector: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:33 +0000
Message-ID: <575218.patch.c8f03f04e977@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/c8f03f04e9778cafe2afe395389d0b935b089d59
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gibberish-detector/package.nix | 1 +
 pkgs/top-level/all-packages.nix                | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gi/gibberish-detector/package.nix

diff --git a/pkgs/by-name/gi/gibberish-detector/package.nix b/pkgs/by-name/gi/gibberish-detector/package.nix
new file mode 100644
index 000000000000..4ac0d54f8e27
--- /dev/null
+++ b/pkgs/by-name/gi/gibberish-detector/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.gibberish-detector
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c29441187aa8..ca9cfe84a70c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1817,8 +1817,6 @@ with pkgs;
 
   gawkInteractive = gawk.override { interactive = true; };
 
-  gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
-
   gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
     gitlabEnterprise = true;
   };
