From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shaperglot: migrate toPythonApplication call to by-name
Date: Tue, 24 Nov 2026 00:32:42 +0000
Message-ID: <592353.patch.baf88013ec18@nixpkgs.nixlore.dev>
In-Reply-To: <592353@nixpkgs.nixlore.dev>
References: <592353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592353/commits/baf88013ec189baf6eb87064a4f403d515c63d82
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaperglot/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sh/shaperglot/package.nix

diff --git a/pkgs/by-name/sh/shaperglot/package.nix b/pkgs/by-name/sh/shaperglot/package.nix
new file mode 100644
index 000000000000..6b1d792f64d7
--- /dev/null
+++ b/pkgs/by-name/sh/shaperglot/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.shaperglot
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1398d711535c..f2772fad90f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1011,8 +1011,6 @@ with pkgs;
 
   inherit (callPackages ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  shaperglot = with python3Packages; toPythonApplication shaperglot;
-
   ufolint = with python3Packages; toPythonApplication ufolint;
 
   ventoy-full = ventoy.override {
