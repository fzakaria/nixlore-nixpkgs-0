From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ufolint: migrate toPythonApplication call to by-name
Date: Tue, 24 Nov 2026 00:28:59 +0000
Message-ID: <592350.patch.012ef9d0305f@nixpkgs.nixlore.dev>
In-Reply-To: <592350@nixpkgs.nixlore.dev>
References: <592350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592350/commits/012ef9d0305fb2011d68a6bce70d1b32cfc2feff
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufolint/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/uf/ufolint/package.nix

diff --git a/pkgs/by-name/uf/ufolint/package.nix b/pkgs/by-name/uf/ufolint/package.nix
new file mode 100644
index 000000000000..f90f689cb1b4
--- /dev/null
+++ b/pkgs/by-name/uf/ufolint/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.ufolint
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99696acf2d8d..10dbe56a921d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1015,8 +1015,6 @@ with pkgs;
 
   shaperglot = with python3Packages; toPythonApplication shaperglot;
 
-  ufolint = with python3Packages; toPythonApplication ufolint;
-
   ventoy-full = ventoy.override {
     withCryptsetup = true;
     withXfs = true;
