From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nss_3_133: init at 3.133
Date: Tue, 08 Dec 2026 23:26:14 +0000
Message-ID: <599632.patch.afb0626aa897@nixpkgs.nixlore.dev>
In-Reply-To: <599632@nixpkgs.nixlore.dev>
References: <599632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599632/commits/afb0626aa8975422b8cf72a90f97b4f7cb222c83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 8812b72bd6b8..b3be4677a249 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5770,6 +5770,7 @@ with pkgs;
 
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
+  nss_3_133 = callPackage ../development/libraries/nss/3_133.nix { };
   nss = nss_esr;
   nssTools = nss.tools;
 
