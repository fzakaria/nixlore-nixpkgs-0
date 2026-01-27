From: "Michael Adler" <michael.adler@siemens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sso-mib: init at 0.7.0
Date: Tue, 27 Jan 2026 14:30:12 +0000
Message-ID: <484398.patch.2e29f288ff91@nixpkgs.nixlore.dev>
In-Reply-To: <484398@nixpkgs.nixlore.dev>
References: <484398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484398/commits/2e29f288ff9156436547af02e175de626b9ccff4
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sso-mib/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ss/sso-mib/package.nix

diff --git a/pkgs/by-name/ss/sso-mib/package.nix b/pkgs/by-name/ss/sso-mib/package.nix
new file mode 100644
index 000000000000..d91d5cf4819e
--- /dev/null
+++ b/pkgs/by-name/ss/sso-mib/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libjwt,
+  libuuid,
+  glib,
+  json-glib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sso-mib";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "siemens";
+    repo = "sso-mib";
+    rev = "v${version}";
+    hash = "sha256-C5Gaes8mAQMNAY51tJu4U26AyQ3Thy6mpXg4ewgMRP8=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    libjwt
+    libuuid
+    glib
+    json-glib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/siemens/sso-mib";
+    description = "C library to interact with a locally running microsoft-identity-broker to get various authentication tokens via DBus.";
+    maintainers = [ maintainers.michaeladler ];
+    platforms = platforms.all;
+    license = [
+      licenses.gpl2Only
+      licenses.lgpl21Only
+    ];
+  };
+}
