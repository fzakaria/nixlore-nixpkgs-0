From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nss_3_133: init at 3.133
Date: Wed, 09 Dec 2026 09:48:11 +0000
Message-ID: <599772.patch.ca57a7ed4aff@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772/commits/ca57a7ed4aff39e620b7d2d337700e611205e054
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209094811.BI2hvVMznVkNXnNK-O8AuRzL_DvPSWfX4Lm8epFMbSk@z>

Workaround for packages that are not compatible with 3.134.

(cherry picked from commit fa883fd8768a44e7a69d8dd704ebbe8ef3d2a631)
---
 pkgs/development/libraries/nss/3_133.nix | 6 ++++++
 pkgs/top-level/all-packages.nix          | 1 +
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/libraries/nss/3_133.nix

diff --git a/pkgs/development/libraries/nss/3_133.nix b/pkgs/development/libraries/nss/3_133.nix
new file mode 100644
index 000000000000..d850e2391d60
--- /dev/null
+++ b/pkgs/development/libraries/nss/3_133.nix
@@ -0,0 +1,6 @@
+import ./generic.nix {
+  version = "3.133";
+  hash = "sha256-WPKNBJvMhoiMbs75qNkzhni57LBEuDamEuQ20HYh75I=";
+  filename = "latest.nix";
+  versionRegex = "NSS_(3)_(133)(?:_(\\d+))?_RTM";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff7ad1e88c30..630fddc723b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6715,6 +6715,7 @@ with pkgs;
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
   nss_esr_3_125 = callPackage ../development/libraries/nss/esr_3_125.nix { };
+  nss_3_133 = callPackage ../development/libraries/nss/3_133.nix { };
   nss = nss_esr;
   nssTools = nss.tools;
 
