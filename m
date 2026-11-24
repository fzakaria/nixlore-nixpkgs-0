From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] xgandalf: init at 1.0-unstable-2026-11-05
Date: Tue, 24 Nov 2026 11:41:59 +0000
Message-ID: <592532.patch.7412b8598479@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/7412b8598479bdfb193d9bd90286d553ace3068e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgandalf/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/xg/xgandalf/package.nix

diff --git a/pkgs/by-name/xg/xgandalf/package.nix b/pkgs/by-name/xg/xgandalf/package.nix
new file mode 100644
index 000000000000..dc472b014c80
--- /dev/null
+++ b/pkgs/by-name/xg/xgandalf/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  pkg-config,
+  ninja,
+  eigen,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "xgandalf";
+  version = "1.0-unstable-2026-11-05";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.desy.de";
+    owner = "thomas.white";
+    repo = "xgandalf";
+    rev = "5bd4626c8dfdc150b2e161f568cb87eba4e6b407";
+    hash = "sha256-lQxXDfxqaDMrL9CXyvVSHhm7MNncEojA8ir29gqwMN0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+  buildInputs = [ eigen ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
+  meta = {
+    description = "XGANDALF indexer";
+    homepage = "https://gitlab.desy.de/thomas.white/xgandalf";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.unix;
+  };
+}
