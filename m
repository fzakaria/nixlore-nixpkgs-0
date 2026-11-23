From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools-headless: migrate override wrapper to by-name to reduce merge conflicts
Date: Mon, 23 Nov 2026 20:54:20 +0000
Message-ID: <592256.patch.20913a547773@nixpkgs.nixlore.dev>
In-Reply-To: <592256@nixpkgs.nixlore.dev>
References: <592256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592256/commits/20913a547773dd2bbaf435162a01dc958339d873
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-vm-tools-headless/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                    | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/op/open-vm-tools-headless/package.nix

diff --git a/pkgs/by-name/op/open-vm-tools-headless/package.nix b/pkgs/by-name/op/open-vm-tools-headless/package.nix
new file mode 100644
index 000000000000..1452728029eb
--- /dev/null
+++ b/pkgs/by-name/op/open-vm-tools-headless/package.nix
@@ -0,0 +1,7 @@
+{
+  open-vm-tools,
+}:
+
+open-vm-tools.override {
+  withX = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f59d1294e86f..92e745dcd162 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7230,8 +7230,6 @@ with pkgs;
     else
       unixtools.net-tools;
 
-  open-vm-tools-headless = open-vm-tools.override { withX = false; };
-
   pam =
     if stdenv.hostPlatform.isLinux then
       linux-pam
