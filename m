From: "Martin Woods" <weti.sobe@pen-net.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.tuxedo-drivers: 4.14.0 -> 4.15.4
Date: Mon, 08 Sep 2025 08:30:27 +0000
Message-ID: <441147.patch.66aa8b29308b@nixpkgs.nixlore.dev>
In-Reply-To: <441147@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147/commits/66aa8b29308b096315daa71cdacb12f05cd66d14
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix    |  6 ++++--
 .../linux/tuxedo-drivers/no-cp-etc-usr.patch         | 12 ++++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index 7386e0b8ddf1..deb5828b7c80 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -11,16 +11,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxedo-drivers-${kernel.version}";
-  version = "4.14.0";
+  version = "4.15.4";
 
   src = fetchFromGitLab {
     group = "tuxedocomputers";
     owner = "development/packages";
     repo = "tuxedo-drivers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-79YZaK8WrHOxSUJWxi4lc+foh4xz3EgRnjw+OrL8yqU=";
+    hash = "sha256-WJeju+czbCw03ALW7yzGAFENCEAvDdKqHvedchd7NVY=";
   };
 
+  patches = [ ./no-cp-etc-usr.patch ];
+
   buildInputs = [ pahole ];
   nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
 
diff --git a/pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch b/pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch
new file mode 100644
index 000000000000..9e94a43d60c5
--- /dev/null
+++ b/pkgs/os-specific/linux/tuxedo-drivers/no-cp-etc-usr.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+index 75a6bc1..6021d42 100644
+--- a/Makefile
++++ b/Makefile
+@@ -30,7 +30,6 @@ all:
+ 
+ install: all
+ 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
+-	cp -r etc usr /
+ 
+ clean:
+ 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
