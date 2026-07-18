From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _7zz-rar: move to pkgs/by-name
Date: Sat, 18 Jul 2026 23:29:16 +0000
Message-ID: <543354.patch.2dcb86fc30fd@nixpkgs.nixlore.dev>
In-Reply-To: <543354@nixpkgs.nixlore.dev>
References: <543354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543354/commits/2dcb86fc30fd7a7239d0aeae32b863138d26d6df
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zz-rar/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/_7/_7zz-rar/package.nix

diff --git a/pkgs/by-name/_7/_7zz-rar/package.nix b/pkgs/by-name/_7/_7zz-rar/package.nix
new file mode 100644
index 000000000000..5a1cf62bda75
--- /dev/null
+++ b/pkgs/by-name/_7/_7zz-rar/package.nix
@@ -0,0 +1,6 @@
+{
+  _7zz,
+}:
+_7zz.override {
+  enableUnfree = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80118b0bb715..d26752b6b5fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -937,8 +937,6 @@ with pkgs;
 
   ### TOOLS
 
-  _7zz-rar = _7zz.override { enableUnfree = true; };
-
   acquire = with python3Packages; toPythonApplication acquire;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
