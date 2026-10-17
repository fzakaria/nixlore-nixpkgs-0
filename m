From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] google-compute-engine: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:34 +0000
Message-ID: <575218.patch.5950680057dc@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/5950680057dc2d59ee826eb6a67d518fe1cdb187
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-compute-engine/package.nix | 1 +
 pkgs/top-level/all-packages.nix                   | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/go/google-compute-engine/package.nix

diff --git a/pkgs/by-name/go/google-compute-engine/package.nix b/pkgs/by-name/go/google-compute-engine/package.nix
new file mode 100644
index 000000000000..bbb8e09ec538
--- /dev/null
+++ b/pkgs/by-name/go/google-compute-engine/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.google-compute-engine
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca9cfe84a70c..8376479de6a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1900,8 +1900,6 @@ with pkgs;
     with-gce = true;
   };
 
-  google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
-
   gparted-full = gparted.override { withAllTools = true; };
 
   gdown = with python3Packages; toPythonApplication gdown;
