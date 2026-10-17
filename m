From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] crossplane: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:08 +0000
Message-ID: <575218.patch.2ecd969552a7@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/2ecd969552a7285d124c4e408583ea8d19c38157
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossplane/package.nix | 1 +
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cr/crossplane/package.nix

diff --git a/pkgs/by-name/cr/crossplane/package.nix b/pkgs/by-name/cr/crossplane/package.nix
new file mode 100644
index 000000000000..739cd7ac6c98
--- /dev/null
+++ b/pkgs/by-name/cr/crossplane/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.crossplane
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9068c242aca..b83607297b38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1359,8 +1359,6 @@ with pkgs;
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
-  crossplane = with python3Packages; toPythonApplication crossplane;
-
   csv2md = with python3Packages; toPythonApplication csv2md;
 
   dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
