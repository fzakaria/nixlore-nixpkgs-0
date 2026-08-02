From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-applet-appgrid: init at 1.9.3
Date: Sun, 02 Aug 2026 23:49:26 +0000
Message-ID: <548616.patch.6c90a2c7f5c9@nixpkgs.nixlore.dev>
In-Reply-To: <548616@nixpkgs.nixlore.dev>
References: <548616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548616/commits/6c90a2c7f5c96807efcd5ddce1297d2c5cdd6acb
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plasma-applet-appgrid/package.nix      | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-applet-appgrid/package.nix

diff --git a/pkgs/by-name/pl/plasma-applet-appgrid/package.nix b/pkgs/by-name/pl/plasma-applet-appgrid/package.nix
new file mode 100644
index 000000000000..8921a978f611
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-applet-appgrid/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  kdePackages,
+}:
+kdePackages.mkKdeDerivation rec {
+  pname = "plasma-applet-appgrid";
+  version = "1.9.3";
+
+  src = fetchFromGitHub {
+    owner = "xarbit";
+    repo = "plasma6-applet-appgrid";
+    rev = "v${version}";
+    hash = "sha256-N5o1fFcnQ074P4MoGWA3rmJOFmFjE+cU2op0EGsOxIg=";
+  };
+
+  __structuredAttrs = true;
+
+  extraBuildInputs = with kdePackages; [
+    plasma-desktop
+    qtdeclarative
+    extra-cmake-modules
+  ];
+
+  meta = with lib; {
+    description = "Grid-centered application launcher";
+    inherit (src.meta) homepage;
+    license = with licenses; [
+      gpl2
+      cc0
+      mit
+    ];
+    maintainers = with maintainers; [ somasis ];
+  };
+}
