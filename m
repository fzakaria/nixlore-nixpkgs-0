From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] amule-web: migrate to by-name
Date: Fri, 08 May 2026 13:54:34 +0000
Message-ID: <518064.patch.d4ee715652c3@nixpkgs.nixlore.dev>
In-Reply-To: <518064@nixpkgs.nixlore.dev>
References: <518064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518064/commits/d4ee715652c326bc1c0d0dae5d47dd0b5b224774
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amule-web/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix       |  6 ------
 2 files changed, 13 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/am/amule-web/package.nix

diff --git a/pkgs/by-name/am/amule-web/package.nix b/pkgs/by-name/am/amule-web/package.nix
new file mode 100644
index 000000000000..a6900be2b59b
--- /dev/null
+++ b/pkgs/by-name/am/amule-web/package.nix
@@ -0,0 +1,13 @@
+{
+  amule,
+  ...
+}@args:
+
+amule.override (
+  {
+    monolithic = false;
+    httpServer = true;
+    mainProgram = "amuleweb";
+  }
+  // removeAttrs args [ "amule" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4538daa76867..ae1e40f86519 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1446,12 +1446,6 @@ with pkgs;
 
   crystfel-headless = crystfel.override { withGui = false; };
 
-  amule-web = amule.override {
-    monolithic = false;
-    httpServer = true;
-    mainProgram = "amuleweb";
-  };
-
   inherit (callPackages ../tools/security/bitwarden-directory-connector { })
     bitwarden-directory-connector-cli
     bitwarden-directory-connector
