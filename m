From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pinkindexer: init at 0-unstable-2026-08-27
Date: Tue, 24 Nov 2026 11:41:58 +0000
Message-ID: <592532.patch.10dea7fd0af2@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/10dea7fd0af29b9bd959b27608752fe3ac0d6343
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinkindexer/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinkindexer/package.nix

diff --git a/pkgs/by-name/pi/pinkindexer/package.nix b/pkgs/by-name/pi/pinkindexer/package.nix
new file mode 100644
index 000000000000..d1927293130b
--- /dev/null
+++ b/pkgs/by-name/pi/pinkindexer/package.nix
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
+  pname = "pinkindexer";
+  version = "0-unstable-2026-08-27";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.desy.de";
+    owner = "thomas.white";
+    repo = "pinkindexer";
+    rev = "855ad0925eef2020ab1fb26b5dc2e83ccf5fd4a8";
+    hash = "sha256-4lqEMn+EJwX24Y2NJ4Pijfamj1JwDHydyfYp+wS8Um0=";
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
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "PinkIndexer algorithm";
+    homepage = "https://gitlab.desy.de/thomas.white/pinkindexer";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.unix;
+  };
+}
