From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gershwin-eau-theme: init at 0-unstable-2026-07-18
Date: Mon, 24 Aug 2026 03:49:35 +0000
Message-ID: <555934.patch.9b2c3895e6dc@nixpkgs.nixlore.dev>
In-Reply-To: <555934@nixpkgs.nixlore.dev>
References: <555934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555934/commits/9b2c3895e6dcafdd509fcb1e9abca17dc3044b5d
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ge/gershwin-eau-theme/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ge/gershwin-eau-theme/package.nix

diff --git a/pkgs/by-name/ge/gershwin-eau-theme/package.nix b/pkgs/by-name/ge/gershwin-eau-theme/package.nix
new file mode 100644
index 000000000000..a3f797f7538f
--- /dev/null
+++ b/pkgs/by-name/ge/gershwin-eau-theme/package.nix
@@ -0,0 +1,43 @@
+{
+  clangStdenv,
+  fetchFromGitHub,
+  gnustep-back,
+  lib,
+  libx11,
+  swift-corelibs-libdispatch,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation {
+  strictDeps = true;
+  __structuredAttrs = true;
+  pname = "gershwin-eau-theme";
+  name = "gershwin-eau-theme";
+  version = "0-unstable-2026-07-18";
+
+  src = fetchFromGitHub {
+    owner = "gershwin-desktop";
+    repo = "gershwin-eau-theme";
+    rev = "1551c7e6fe86858ebe09cee3ee0fa8d92b1cc9da";
+    hash = "sha256-AkPkjVvK2ARPGMK4k7EgaHksO5+68Tsc8uUKI+PfZtQ=";
+  };
+
+  nativeBuildInputs = [
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [
+    gnustep-back
+    libx11
+    swift-corelibs-libdispatch
+  ];
+
+  meta = {
+    homepage = "https://github.com/gershwin-desktop/gershwin-eau-theme";
+    description = "The default theme for the Gershwin Desktop";
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+    ];
+  };
+  platforms = lib.platforms.linux;
+}
