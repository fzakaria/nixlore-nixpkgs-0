From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nss_3_114: init
Date: Thu, 21 Aug 2025 17:38:56 +0000
Message-ID: <435623.patch.2050ae84b5d6@nixpkgs.nixlore.dev>
In-Reply-To: <435623@nixpkgs.nixlore.dev>
References: <435623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435623/commits/2050ae84b5d617d95ddcd8292afe5d205c79af8d
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the latest version that works for Firefox versions between 129
and 142 inclusive, and is included Nixpkgs-wide because the issue that
prevents 3.115 from working with later versions of Firefox may also
affect other software.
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
index 04521e6c4eab..2d0914e36e76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8638,6 +8638,7 @@ with pkgs;
   };
 
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
+  nss_3_114 = callPackage ../development/libraries/nss/3_114.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
   nss = nss_esr;
   nssTools = nss.tools;
