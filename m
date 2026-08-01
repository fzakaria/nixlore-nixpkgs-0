From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kdePackages.kirigami-app-components: init at 1.0.2
Date: Sat, 01 Aug 2026 21:02:18 +0000
Message-ID: <548209.patch.316f07dcbf90@nixpkgs.nixlore.dev>
In-Reply-To: <548209@nixpkgs.nixlore.dev>
References: <548209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548209/commits/316f07dcbf903bc2872c8c0e9a14454195fef398
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../misc/kirigami-app-components/default.nix  | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/kde/misc/kirigami-app-components/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index cc293c15cca2..3db9b92ebdfc 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -74,6 +74,7 @@ let
         kdevelop-pg-qt = self.callPackage ./misc/kdevelop-pg-qt { };
         kdsoap-ws-discovery-client = self.callPackage ./misc/kdsoap-ws-discovery-client { };
         kirigami-addons = self.callPackage ./misc/kirigami-addons { };
+        kirigami-app-components = self.callPackage ./misc/kirigami-app-components { };
         kio-extras-kf5 = self.callPackage ./misc/kio-extras-kf5 { };
         kio-fuse = self.callPackage ./misc/kio-fuse { };
         kio-s3 = self.callPackage ./misc/kio-s3 { };
diff --git a/pkgs/kde/misc/kirigami-app-components/default.nix b/pkgs/kde/misc/kirigami-app-components/default.nix
new file mode 100644
index 000000000000..6b64d4082d9d
--- /dev/null
+++ b/pkgs/kde/misc/kirigami-app-components/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+}:
+mkKdeDerivation rec {
+  pname = "kirigami-app-components";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kirigami-app-components/kirigami-app-components-${version}.tar.xz";
+    hash = "sha256-a/2eCjpLfRdQXww8DDlWKBZZc7b0zx5Keh8zQoc7RNA=";
+  };
+
+  meta.license = with lib.licenses; [
+    bsd3
+    cc0
+    fsfap
+    lgpl2Plus
+    lgpl21Plus
+  ];
+}
