From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.kio-snapshot: init at 1.0.0
Date: Sat, 22 Aug 2026 18:45:14 +0000
Message-ID: <555472.patch.8da980fe350c@nixpkgs.nixlore.dev>
In-Reply-To: <555472@nixpkgs.nixlore.dev>
References: <555472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555472/commits/8da980fe350cbbb032106ec15f98609852876e2d
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                   |  1 +
 pkgs/kde/misc/kio-snapshot/default.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/kde/misc/kio-snapshot/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 3db9b92ebdfc..3b481a23d166 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -78,6 +78,7 @@ let
         kio-extras-kf5 = self.callPackage ./misc/kio-extras-kf5 { };
         kio-fuse = self.callPackage ./misc/kio-fuse { };
         kio-s3 = self.callPackage ./misc/kio-s3 { };
+        kio-snapshot = self.callPackage ./misc/kio-snapshot { };
         klevernotes = self.callPackage ./misc/klevernotes { };
         ktextaddons = self.callPackage ./misc/ktextaddons { };
         kup = self.callPackage ./misc/kup { };
diff --git a/pkgs/kde/misc/kio-snapshot/default.nix b/pkgs/kde/misc/kio-snapshot/default.nix
new file mode 100644
index 000000000000..888f25fcf298
--- /dev/null
+++ b/pkgs/kde/misc/kio-snapshot/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+  pkg-config,
+  btrfs-progs,
+}:
+mkKdeDerivation rec {
+  pname = "kio-snapshot";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kio-snapshot/kio-snapshot-${version}.tar.xz";
+    hash = "sha256-RxPQxgsYa+8LwPmSCTyLriRz03gIro1zF5qyVxzop9I=";
+  };
+
+  extraNativeBuildInputs = [ pkg-config ];
+
+  extraBuildInputs = [ btrfs-progs ];
+
+  meta = {
+    license = lib.licenses.lgpl2Plus;
+    maintainers = [ lib.maintainers.i-love-lean ];
+  };
+}
