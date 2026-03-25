From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gap-{full,minimal}: migrate to by-name
Date: Wed, 25 Mar 2026 13:28:21 +0000
Message-ID: <503373.patch.265b4c378eac@nixpkgs.nixlore.dev>
In-Reply-To: <503373@nixpkgs.nixlore.dev>
References: <503373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503373/commits/265b4c378eac4863eb0dd3bdf3ae2b4e33832d1b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap-full/package.nix    | 10 ++++++++++
 pkgs/by-name/ga/gap-minimal/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix         |  6 ------
 3 files changed, 20 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ga/gap-full/package.nix
 create mode 100644 pkgs/by-name/ga/gap-minimal/package.nix

diff --git a/pkgs/by-name/ga/gap-full/package.nix b/pkgs/by-name/ga/gap-full/package.nix
new file mode 100644
index 000000000000..01e1357244c0
--- /dev/null
+++ b/pkgs/by-name/ga/gap-full/package.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  gap,
+}:
+
+lib.lowPrio (
+  gap.override {
+    packageSet = "full";
+  }
+)
diff --git a/pkgs/by-name/ga/gap-minimal/package.nix b/pkgs/by-name/ga/gap-minimal/package.nix
new file mode 100644
index 000000000000..f2b05c9327f2
--- /dev/null
+++ b/pkgs/by-name/ga/gap-minimal/package.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  gap,
+}:
+
+lib.lowPrio (
+  gap.override {
+    packageSet = "minimal";
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f73380742e87..3d7106151ae5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10287,12 +10287,6 @@ with pkgs;
     trilinos = trilinos-mpi;
   };
 
-  ### SCIENCE / MATH
-
-  gap-minimal = lowPrio (gap.override { packageSet = "minimal"; });
-
-  gap-full = lowPrio (gap.override { packageSet = "full"; });
-
   ### SCIENCE / MISC
 
   boinc-headless = boinc.override { headless = true; };
