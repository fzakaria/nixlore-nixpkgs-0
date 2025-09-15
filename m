From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nss_3_115: init at 3.115.1
Date: Mon, 15 Sep 2025 21:19:29 +0000
Message-ID: <443267.patch.472efdf15424@nixpkgs.nixlore.dev>
In-Reply-To: <443267@nixpkgs.nixlore.dev>
References: <443267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443267/commits/472efdf15424072cb83cb75c2f9ac17e68b2f2cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for Firefox 143.

(cherry picked from commit b400ff0bb7b407d137c0697d8b48a3dd89cb8691)
---
 pkgs/development/libraries/nss/3_115.nix | 6 ++++++
 pkgs/top-level/all-packages.nix          | 1 +
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/libraries/nss/3_115.nix

diff --git a/pkgs/development/libraries/nss/3_115.nix b/pkgs/development/libraries/nss/3_115.nix
new file mode 100644
index 000000000000..7436aee6c513
--- /dev/null
+++ b/pkgs/development/libraries/nss/3_115.nix
@@ -0,0 +1,6 @@
+import ./generic.nix {
+  version = "3.115.1";
+  hash = "sha256-SuXNqRW0lBPioYxmoGa3ZbfxC7ud6TW3xVpakVwtm14=";
+  filename = "3_115.nix";
+  versionRegex = "NSS_(3)_(115)(?:_(\\d+))?_RTM";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91d181d5e86d..c4c002a07fdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9211,6 +9211,7 @@ with pkgs;
   };
 
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
+  nss_3_115 = callPackage ../development/libraries/nss/3_115.nix { };
   nss_3_114 = callPackage ../development/libraries/nss/3_114.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
   nss = nss_esr;
