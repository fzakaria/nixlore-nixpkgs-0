From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] online-judge-tools: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:23 +0000
Message-ID: <575218.patch.9f6e6147f450@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/9f6e6147f450981b3ba383139d8b20c74ae8c795
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/online-judge-tools/package.nix | 1 +
 pkgs/top-level/all-packages.nix                | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/on/online-judge-tools/package.nix

diff --git a/pkgs/by-name/on/online-judge-tools/package.nix b/pkgs/by-name/on/online-judge-tools/package.nix
new file mode 100644
index 000000000000..dd03dfd516df
--- /dev/null
+++ b/pkgs/by-name/on/online-judge-tools/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.online-judge-tools
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e103b2f01dc9..ae38948a0a82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1498,8 +1498,6 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
-
   inherit (ocamlPackages) patdiff;
 
   patool = with python3Packages; toPythonApplication patool;
