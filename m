From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] selinuxPackages: init
Date: Sun, 01 Feb 2026 03:03:42 +0000
Message-ID: <485821.patch.4c791d4c5ab9@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/4c791d4c5ab96912d3034d3867e2f47a7788e026
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collect all the SELinux packages from around nixpkgs into one package
set. This will ensure that we don't miss them for updates.
---
 pkgs/os-specific/linux/selinux/default.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/os-specific/linux/selinux/default.nix

diff --git a/pkgs/os-specific/linux/selinux/default.nix b/pkgs/os-specific/linux/selinux/default.nix
new file mode 100644
index 000000000000..2a539affbd35
--- /dev/null
+++ b/pkgs/os-specific/linux/selinux/default.nix
@@ -0,0 +1,14 @@
+{
+  checkpolicy,
+  libselinux,
+  libsemanage,
+  libsepol,
+  policycoreutils,
+  selinux-python,
+  selinux-refpolicy,
+  selinux-sandbox,
+  semodule-utils,
+  setools,
+}@packages:
+
+packages
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4518afadbda5..3aef73bb1576 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12855,6 +12855,8 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
+  selinuxPackages = recurseIntoAttrs (callPackage ../os-specific/linux/selinux { });
+
   snscrape = with python3Packages; toPythonApplication snscrape;
 
   sourceAndTags = callPackage ../misc/source-and-tags {
