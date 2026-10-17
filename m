From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] jsbeautifier: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:52 +0000
Message-ID: <575218.patch.136bdb46bd21@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/136bdb46bd2136354e9e4e98885e4a93631c262f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsbeautifier/package.nix | 1 +
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/js/jsbeautifier/package.nix

diff --git a/pkgs/by-name/js/jsbeautifier/package.nix b/pkgs/by-name/js/jsbeautifier/package.nix
new file mode 100644
index 000000000000..43e9b1ab8bc2
--- /dev/null
+++ b/pkgs/by-name/js/jsbeautifier/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.jsbeautifier
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8264bce789bb..9199ce09e175 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2004,8 +2004,6 @@ with pkgs;
 
   jl = haskellPackages.jl;
 
-  jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
-
   json-schema-for-humans = with python3Packages; toPythonApplication json-schema-for-humans;
 
   jupyter = callPackage ../applications/editors/jupyter { };
