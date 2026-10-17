From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nodepy-runtime: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:19 +0000
Message-ID: <575218.patch.fc047a02a310@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/fc047a02a310084dc12b0e12def0b864a1b368ee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodepy-runtime/package.nix | 1 +
 pkgs/top-level/all-packages.nix            | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/no/nodepy-runtime/package.nix

diff --git a/pkgs/by-name/no/nodepy-runtime/package.nix b/pkgs/by-name/no/nodepy-runtime/package.nix
new file mode 100644
index 000000000000..d92d3b7b0f8a
--- /dev/null
+++ b/pkgs/by-name/no/nodepy-runtime/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.nodepy-runtime
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0e29a2ddc01..070a79086e05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1498,8 +1498,6 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  nodepy-runtime = with python3.pkgs; toPythonApplication nodepy-runtime;
-
   nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
 
   nsz = with python3.pkgs; toPythonApplication nsz;
