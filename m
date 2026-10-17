From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] dataclass-wizard: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:10 +0000
Message-ID: <575218.patch.4fbf9190f8fb@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/4fbf9190f8fbd4d73f57d645f40b83f272e73694
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dataclass-wizard/package.nix | 1 +
 pkgs/top-level/all-packages.nix              | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/da/dataclass-wizard/package.nix

diff --git a/pkgs/by-name/da/dataclass-wizard/package.nix b/pkgs/by-name/da/dataclass-wizard/package.nix
new file mode 100644
index 000000000000..bedb4f5a0e40
--- /dev/null
+++ b/pkgs/by-name/da/dataclass-wizard/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.dataclass-wizard
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8300fc0dbac..54203673816b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1359,8 +1359,6 @@ with pkgs;
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
-  dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
-
   datasette = with python3Packages; toPythonApplication datasette;
 
   discourse = callPackage ../servers/web-apps/discourse { };
