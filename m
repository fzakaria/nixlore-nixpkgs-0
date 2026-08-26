From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gershwin-assets: init at 0-unstable-2026-02-01
Date: Wed, 26 Aug 2026 21:05:56 +0000
Message-ID: <556828.patch.7905ead2da1f@nixpkgs.nixlore.dev>
In-Reply-To: <556828@nixpkgs.nixlore.dev>
References: <556828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556828/commits/7905ead2da1f7e18e34d1f93dd9ed2bd055820d9
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gershwin-assets/package.nix | 31 +++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ge/gershwin-assets/package.nix

diff --git a/pkgs/by-name/ge/gershwin-assets/package.nix b/pkgs/by-name/ge/gershwin-assets/package.nix
new file mode 100644
index 000000000000..9590f9a2a726
--- /dev/null
+++ b/pkgs/by-name/ge/gershwin-assets/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation {
+  strictDeps = true;
+  __structuredAttrs = true;
+  pname = "gershwin-assets";
+  version = "0-unstable-2026-02-01";
+  dontBuild = true;
+
+  src = fetchFromGitHub {
+    owner = "gershwin-desktop";
+    repo = "gershwin-assets";
+    rev = "9266b6edd28ce7fb6d9e6dfcf9cca4cc4b1c3038";
+    hash = "sha256-Scc33jaG/lJqEjunU9MGKGIM47YgRACoipsWsnPe2U8=";
+  };
+
+  env.DESTDIR = placeholder "out";
+
+  meta = {
+    homepage = "https://github.com/gershwin-desktop/gershwin-assets";
+    description = "Assets for the Gershwin Desktop";
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+    ];
+  };
+  platforms = lib.platforms.linux;
+}
