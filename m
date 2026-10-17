From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] cleanit: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:04 +0000
Message-ID: <575218.patch.f50ad9f8c7e6@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/f50ad9f8c7e624bef81575c4f2748ddead57329a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cleanit/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cl/cleanit/package.nix

diff --git a/pkgs/by-name/cl/cleanit/package.nix b/pkgs/by-name/cl/cleanit/package.nix
new file mode 100644
index 000000000000..ee8046836f4e
--- /dev/null
+++ b/pkgs/by-name/cl/cleanit/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.cleanit
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0955e8d0dac6..98082247e065 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1335,8 +1335,6 @@ with pkgs;
       '';
     });
 
-  cleanit = with python3Packages; toPythonApplication cleanit;
-
   clickgen = with python3Packages; toPythonApplication clickgen;
 
   coloredlogs = with python3Packages; toPythonApplication coloredlogs;
