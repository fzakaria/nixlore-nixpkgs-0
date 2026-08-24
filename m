From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 21:48:03 +0000
Message-ID: <556229.patch.4ade5a1a289c@nixpkgs.nixlore.dev>
In-Reply-To: <556229@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229/commits/4ade5a1a289c0c25da599fd8a8b4d44a5bf1d480
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gershwin-system/package.nix | 34 +++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ge/gershwin-system/package.nix

diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
new file mode 100644
index 000000000000..c967e9ca0e34
--- /dev/null
+++ b/pkgs/by-name/ge/gershwin-system/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "gershwin-system";
+  version = "0-unstable-2026-08-19";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gershwin-desktop";
+    repo = "gershwin-system";
+    rev = "a29ac743fea4388d580467e1998d7bf4c06b1de2";
+    hash = "sha256-T/1iGevtrkIfoUVDu645UTujd+lhUxOuGiYfCYlaCYw=";
+  };
+
+  dontBuild = true;
+
+  env.DESTDIR = placeholder "out";
+
+  meta = {
+    homepage = "https://github.com/gershwin-desktop/gershwin-system";
+    description = "Gershwin Desktop configuration defaults and scaffolding files";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+    ];
+  };
+  platforms = lib.platforms.linux;
+}
