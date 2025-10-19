From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] etcd: move to pkgs/by-name
Date: Sun, 19 Oct 2025 13:25:26 +0000
Message-ID: <453537.patch.293a035c694a@nixpkgs.nixlore.dev>
In-Reply-To: <453537@nixpkgs.nixlore.dev>
References: <453537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453537/commits/293a035c694a5699b5ea702d5ef52966b0bf33b4
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etcd/README.md   | 26 ++++++++++++++++++++++++++
 pkgs/by-name/et/etcd/package.nix |  3 +++
 pkgs/servers/etcd/README.md      | 26 --------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 4 files changed, 29 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/et/etcd/README.md
 create mode 100644 pkgs/by-name/et/etcd/package.nix
 delete mode 100644 pkgs/servers/etcd/README.md

diff --git a/pkgs/by-name/et/etcd/README.md b/pkgs/by-name/et/etcd/README.md
new file mode 100644
index 000000000000..9bbfded958e1
--- /dev/null
+++ b/pkgs/by-name/et/etcd/README.md
@@ -0,0 +1,26 @@
+# etcd
+
+
+## Upstream release cadence and support
+
+The etcd project maintains release branches for the current version and previous release.
+
+For example, when v3.5 is the current version, v3.4 is supported. When v3.6 is released, v3.4 goes out of support.
+
+Reference: https://etcd.io/docs/v3.5/op-guide/versioning/
+
+
+## NixOS release and etcd version upkeep
+
+Every major/minor version bump of `etcd` top-level alias in nixpkgs requires a notification in the next NixOS release notes scheduling the removal of the now unsupported etcd version.
+
+After every NixOS release, the unsupported etcd versions should be removed by etcd maintainers.
+
+
+## User guidelines on etcd upgrades
+
+Before upgrading a NixOS release, certify to upgrade etcd to the latest version in the current used release.
+
+Manual steps might be required for the upgrade.
+
+NixOS release notes might have instructions on how to proceed on upgrades.
diff --git a/pkgs/by-name/et/etcd/package.nix b/pkgs/by-name/et/etcd/package.nix
new file mode 100644
index 000000000000..1d70cbf0fd3b
--- /dev/null
+++ b/pkgs/by-name/et/etcd/package.nix
@@ -0,0 +1,3 @@
+{ etcd_3_5 }:
+
+etcd_3_5
diff --git a/pkgs/servers/etcd/README.md b/pkgs/servers/etcd/README.md
deleted file mode 100644
index 9bbfded958e1..000000000000
--- a/pkgs/servers/etcd/README.md
+++ /dev/null
@@ -1,26 +0,0 @@
-# etcd
-
-
-## Upstream release cadence and support
-
-The etcd project maintains release branches for the current version and previous release.
-
-For example, when v3.5 is the current version, v3.4 is supported. When v3.6 is released, v3.4 goes out of support.
-
-Reference: https://etcd.io/docs/v3.5/op-guide/versioning/
-
-
-## NixOS release and etcd version upkeep
-
-Every major/minor version bump of `etcd` top-level alias in nixpkgs requires a notification in the next NixOS release notes scheduling the removal of the now unsupported etcd version.
-
-After every NixOS release, the unsupported etcd versions should be removed by etcd maintainers.
-
-
-## User guidelines on etcd upgrades
-
-Before upgrading a NixOS release, certify to upgrade etcd to the latest version in the current used release.
-
-Manual steps might be required for the upgrade.
-
-NixOS release notes might have instructions on how to proceed on upgrades.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3792378c18dc..dd2734def4c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9292,8 +9292,6 @@ with pkgs;
 
   dodgy = with python3Packages; toPythonApplication dodgy;
 
-  etcd = etcd_3_5;
-
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
     withExtraLuaPackages = _: [ ];
