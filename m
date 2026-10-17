From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] json-schema-for-humans: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:53 +0000
Message-ID: <575218.patch.b8efd9729176@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/b8efd972917678a582b21f74c75c6c34f65fdd61
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-schema-for-humans/package.nix | 1 +
 pkgs/top-level/all-packages.nix                    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/js/json-schema-for-humans/package.nix

diff --git a/pkgs/by-name/js/json-schema-for-humans/package.nix b/pkgs/by-name/js/json-schema-for-humans/package.nix
new file mode 100644
index 000000000000..da569ac44712
--- /dev/null
+++ b/pkgs/by-name/js/json-schema-for-humans/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.json-schema-for-humans
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9199ce09e175..44a03b0a212a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2004,8 +2004,6 @@ with pkgs;
 
   jl = haskellPackages.jl;
 
-  json-schema-for-humans = with python3Packages; toPythonApplication json-schema-for-humans;
-
   jupyter = callPackage ../applications/editors/jupyter { };
 
   jupyter-all = jupyter.override {
