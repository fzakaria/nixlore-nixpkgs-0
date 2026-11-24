From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nss_esr_3_125: init at 3.125.1
Date: Tue, 24 Nov 2026 09:32:18 +0000
Message-ID: <592506.patch.21356a46d7df@nixpkgs.nixlore.dev>
In-Reply-To: <592506@nixpkgs.nixlore.dev>
References: <592506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592506/commits/21356a46d7dfe08a0a03ef34186eee0932741c26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/esr_3_125.nix | 6 ++++++
 pkgs/top-level/all-packages.nix              | 1 +
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/libraries/nss/esr_3_125.nix

diff --git a/pkgs/development/libraries/nss/esr_3_125.nix b/pkgs/development/libraries/nss/esr_3_125.nix
new file mode 100644
index 000000000000..6b43277e127d
--- /dev/null
+++ b/pkgs/development/libraries/nss/esr_3_125.nix
@@ -0,0 +1,6 @@
+import ./generic.nix {
+  version = "3.125.1";
+  hash = "sha256-wDS74N0i3+easINZb2uq7FbcgrxXhUee5BLJlTTgEk8=";
+  filename = "esr.nix";
+  versionRegex = "NSS_(3)_(125)(?:_(\\d+))?_RTM";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e87943ebcc1..0b4b8715bcfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6712,6 +6712,7 @@ with pkgs;
 
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
+  nss_esr_3_125 = callPackage ../development/libraries/nss/esr_3_125.nix { };
   nss = nss_esr;
   nssTools = nss.tools;
 
