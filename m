From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump2version: migrate toPythonApplication wrapper to by-name
Date: Tue, 24 Nov 2026 00:45:30 +0000
Message-ID: <592361.patch.0439054dafb9@nixpkgs.nixlore.dev>
In-Reply-To: <592361@nixpkgs.nixlore.dev>
References: <592361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592361/commits/0439054dafb93b139390817ea9087f7b99f802bc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bump2version/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bu/bump2version/package.nix

diff --git a/pkgs/by-name/bu/bump2version/package.nix b/pkgs/by-name/bu/bump2version/package.nix
new file mode 100644
index 000000000000..2d90ad21646f
--- /dev/null
+++ b/pkgs/by-name/bu/bump2version/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.bump2version
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99696acf2d8d..e43be13d3e07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1038,8 +1038,6 @@ with pkgs;
 
   winbox = winbox4;
 
-  bump2version = with python3Packages; toPythonApplication bump2version;
-
   datalad = with python3Packages; toPythonApplication datalad;
 
   datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
