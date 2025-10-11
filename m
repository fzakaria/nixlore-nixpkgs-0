From: "Martin Woods" <weti.sobe@pen-net.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxedo-drivers: 4.15.4 -> 4.16.0
Date: Sat, 11 Oct 2025 10:59:54 +0000
Message-ID: <450968.patch.8d87bb479de5@nixpkgs.nixlore.dev>
In-Reply-To: <450968@nixpkgs.nixlore.dev>
References: <450968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450968/commits/8d87bb479de558819a33bb47b89427feddf98794
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix    |  6 +++---
 .../linux/tuxedo-drivers/no-cp-etc-usr.patch         | 12 ------------
 .../os-specific/linux/tuxedo-drivers/no-cp-usr.patch | 12 ++++++++++++
 3 files changed, 15 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch
 create mode 100644 pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index 2023553cd3db..ad86e6220e40 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -13,17 +13,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxedo-drivers-${kernel.version}";
-  version = "4.15.4";
+  version = "4.16.0";
 
   src = fetchFromGitLab {
     group = "tuxedocomputers";
     owner = "development/packages";
     repo = "tuxedo-drivers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WJeju+czbCw03ALW7yzGAFENCEAvDdKqHvedchd7NVY=";
+    hash = "sha256-NjKhr8wsnoKSFx5kEXVaQ2SQzAX8XG8ENpYKOSMB2yc=";
   };
 
-  patches = [ ./no-cp-etc-usr.patch ];
+  patches = [ ./no-cp-usr.patch ];
 
   postInstall = ''
     echo "Running postInstallhook"
diff --git a/pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch b/pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch
deleted file mode 100644
index 9e94a43d60c5..000000000000
--- a/pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 75a6bc1..6021d42 100644
---- a/Makefile
-+++ b/Makefile
-@@ -30,7 +30,6 @@ all:
- 
- install: all
- 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
--	cp -r etc usr /
- 
- clean:
- 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
diff --git a/pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch b/pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch
new file mode 100644
index 000000000000..124b79c98a17
--- /dev/null
+++ b/pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+index 75a6bc1..6021d42 100644
+--- a/Makefile
++++ b/Makefile
+@@ -30,7 +30,6 @@ all:
+ 
+ install: all
+ 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
+-	cp -r usr /
+ 
+ clean:
+ 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
