From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _7zz-rar: move to pkgs/by-name
Date: Sun, 19 Jul 2026 21:52:27 +0000
Message-ID: <543629.patch.189ba49885f9@nixpkgs.nixlore.dev>
In-Reply-To: <543629@nixpkgs.nixlore.dev>
References: <543629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543629/commits/189ba49885f99f5a6b87b10faad200ba99734579
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2dcb86fc30fd7a7239d0aeae32b863138d26d6df)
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
index 3eb0e538a622..65a428341deb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1009,8 +1009,6 @@ with pkgs;
 
   ### TOOLS
 
-  _7zz-rar = _7zz.override { enableUnfree = true; };
-
   acquire = with python3Packages; toPythonApplication acquire;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
