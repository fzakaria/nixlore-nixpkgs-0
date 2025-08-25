From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nss_3_114: init
Date: Mon, 25 Aug 2025 21:07:07 +0000
Message-ID: <436887.patch.54a5d9b0ab38@nixpkgs.nixlore.dev>
In-Reply-To: <436887@nixpkgs.nixlore.dev>
References: <436887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436887/commits/54a5d9b0ab38a8b2c11c282af139df9552d221b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the latest version that works for Firefox versions between 129
and 142 inclusive, and is included Nixpkgs-wide because the issue that
prevents 3.115 from working with later versions of Firefox may also
affect other software.

(cherry picked from commit 2050ae84b5d617d95ddcd8292afe5d205c79af8d)
---
 pkgs/development/libraries/nss/3_114.nix | 4 ++++
 pkgs/top-level/all-packages.nix          | 1 +
 2 files changed, 5 insertions(+)
 create mode 100644 pkgs/development/libraries/nss/3_114.nix

diff --git a/pkgs/development/libraries/nss/3_114.nix b/pkgs/development/libraries/nss/3_114.nix
new file mode 100644
index 000000000000..3d17c3de971c
--- /dev/null
+++ b/pkgs/development/libraries/nss/3_114.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "3.114";
+  hash = "sha256-YVtXk1U9JtqfOH7+m/+bUI/yXJcydqjjGbCy/5xbMe8=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba57fcb5de31..399e261785a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9213,6 +9213,7 @@ with pkgs;
   };
 
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
+  nss_3_114 = callPackage ../development/libraries/nss/3_114.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
   nss = nss_esr;
   nssTools = nss.tools;
