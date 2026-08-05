From: "daroche" <him@daroche.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.kio-s3: init at 1.0.2
Date: Wed, 05 Aug 2026 18:27:56 +0000
Message-ID: <549621.patch.16ed75137d40@nixpkgs.nixlore.dev>
In-Reply-To: <549621@nixpkgs.nixlore.dev>
References: <549621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549621/commits/16ed75137d408908ebdb135081ba7f21625ddb90
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix             |  1 +
 pkgs/kde/misc/kio-s3/default.nix | 35 ++++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/kde/misc/kio-s3/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 217405da9e33..cc293c15cca2 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -76,6 +76,7 @@ let
         kirigami-addons = self.callPackage ./misc/kirigami-addons { };
         kio-extras-kf5 = self.callPackage ./misc/kio-extras-kf5 { };
         kio-fuse = self.callPackage ./misc/kio-fuse { };
+        kio-s3 = self.callPackage ./misc/kio-s3 { };
         klevernotes = self.callPackage ./misc/klevernotes { };
         ktextaddons = self.callPackage ./misc/ktextaddons { };
         kup = self.callPackage ./misc/kup { };
diff --git a/pkgs/kde/misc/kio-s3/default.nix b/pkgs/kde/misc/kio-s3/default.nix
new file mode 100644
index 000000000000..d52ca14e1a79
--- /dev/null
+++ b/pkgs/kde/misc/kio-s3/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+  pkg-config,
+  aws-sdk-cpp,
+  kcmutils,
+}:
+let
+  aws-sdk-cpp-s3 = aws-sdk-cpp.override { apis = [ "s3" ]; };
+in
+mkKdeDerivation rec {
+  pname = "kio-s3";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kio-s3/kio-s3-${version}.tar.xz";
+    hash = "sha256-zixxrZm1U6iaCyZeGBe1lP9ojDqd2qOaekkEa6dyEao=";
+  };
+
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [
+    aws-sdk-cpp-s3
+    kcmutils
+  ];
+
+  meta = {
+    license = with lib.licenses; [
+      bsd3
+      cc-by-10
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ daroche ];
+  };
+}
