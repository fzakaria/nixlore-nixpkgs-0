From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] coloredlogs: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:06 +0000
Message-ID: <575218.patch.d1ad1a5c851d@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/d1ad1a5c851d130ff3c7273d5cb581c5e213e1e8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coloredlogs/package.nix | 1 +
 pkgs/top-level/all-packages.nix         | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/co/coloredlogs/package.nix

diff --git a/pkgs/by-name/co/coloredlogs/package.nix b/pkgs/by-name/co/coloredlogs/package.nix
new file mode 100644
index 000000000000..6eaf1d5430c4
--- /dev/null
+++ b/pkgs/by-name/co/coloredlogs/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.coloredlogs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6200aaaf2923..4474deb72c67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1335,8 +1335,6 @@ with pkgs;
       '';
     });
 
-  coloredlogs = with python3Packages; toPythonApplication coloredlogs;
-
   czkawka-full = czkawka.wrapper.override {
     extraPackages = [ ffmpeg ];
   };
