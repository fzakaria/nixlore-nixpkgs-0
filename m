From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seabios-{coreboot,csm,qemu}: migrate overrides to by-name
Date: Sun, 01 Nov 2026 21:22:30 +0000
Message-ID: <581939.patch.803999f4c583@nixpkgs.nixlore.dev>
In-Reply-To: <581939@nixpkgs.nixlore.dev>
References: <581939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581939/commits/803999f4c58390cd749b88e1a4b1f0c463140dc2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seabios-coreboot/package.nix | 7 +++++++
 pkgs/by-name/se/seabios-csm/package.nix      | 7 +++++++
 pkgs/by-name/se/seabios-qemu/package.nix     | 7 +++++++
 pkgs/top-level/all-packages.nix              | 4 ----
 4 files changed, 21 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/se/seabios-coreboot/package.nix
 create mode 100644 pkgs/by-name/se/seabios-csm/package.nix
 create mode 100644 pkgs/by-name/se/seabios-qemu/package.nix

diff --git a/pkgs/by-name/se/seabios-coreboot/package.nix b/pkgs/by-name/se/seabios-coreboot/package.nix
new file mode 100644
index 000000000000..11de486dd88c
--- /dev/null
+++ b/pkgs/by-name/se/seabios-coreboot/package.nix
@@ -0,0 +1,7 @@
+{
+  seabios,
+}:
+
+seabios.override {
+  ___build-type = "coreboot";
+}
diff --git a/pkgs/by-name/se/seabios-csm/package.nix b/pkgs/by-name/se/seabios-csm/package.nix
new file mode 100644
index 000000000000..9a49791fa2c9
--- /dev/null
+++ b/pkgs/by-name/se/seabios-csm/package.nix
@@ -0,0 +1,7 @@
+{
+  seabios,
+}:
+
+seabios.override {
+  ___build-type = "csm";
+}
diff --git a/pkgs/by-name/se/seabios-qemu/package.nix b/pkgs/by-name/se/seabios-qemu/package.nix
new file mode 100644
index 000000000000..ec4ca3aab957
--- /dev/null
+++ b/pkgs/by-name/se/seabios-qemu/package.nix
@@ -0,0 +1,7 @@
+{
+  seabios,
+}:
+
+seabios.override {
+  ___build-type = "qemu";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0980a7c08dc5..425d0074b7b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1599,10 +1599,6 @@ with pkgs;
 
   nltk-data = recurseIntoAttrs (callPackage ../tools/text/nltk-data { });
 
-  seabios-coreboot = seabios.override { ___build-type = "coreboot"; };
-  seabios-csm = seabios.override { ___build-type = "csm"; };
-  seabios-qemu = seabios.override { ___build-type = "qemu"; };
-
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
   nodepy-runtime = with python3.pkgs; toPythonApplication nodepy-runtime;
