From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nss_3_133: init at 3.133
Date: Tue, 08 Dec 2026 15:41:11 +0000
Message-ID: <599384.patch.fa883fd8768a@nixpkgs.nixlore.dev>
In-Reply-To: <599384@nixpkgs.nixlore.dev>
References: <599384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599384/commits/fa883fd8768a44e7a69d8dd704ebbe8ef3d2a631
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for packages that are not compatible with 3.134.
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
index 148d76ace28f..b81ae5b6b9a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5752,6 +5752,7 @@ with pkgs;
 
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
+  nss_3_133 = callPackage ../development/libraries/nss/3_133.nix { };
   nss = nss_esr;
   nssTools = nss.tools;
 
