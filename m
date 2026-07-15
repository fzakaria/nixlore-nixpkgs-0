From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] daqp: init at 0.9.1
Date: Wed, 15 Jul 2026 12:40:33 +0000
Message-ID: <542223.patch.ab1d2a2e33eb@nixpkgs.nixlore.dev>
In-Reply-To: <542223@nixpkgs.nixlore.dev>
References: <542223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542223/commits/ab1d2a2e33eba259bdf148a3d72d16af978e68a8
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daqp/package.nix | 50 ++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/da/daqp/package.nix

diff --git a/pkgs/by-name/da/daqp/package.nix b/pkgs/by-name/da/daqp/package.nix
new file mode 100644
index 000000000000..607d0ff217ea
--- /dev/null
+++ b/pkgs/by-name/da/daqp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  eigen,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "daqp";
+  version = "0.9.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "darnstrom";
+    repo = "daqp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ms+N/m33zqO0qgtQykOI++eCkDPf50qf8lbi+tO5ae0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    eigen
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "EIGEN" true)
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/darnstrom/daqp/releases/tag/${finalAttrs.src.tag}";
+    description = "Dual active-set algorithm for convex quadratic programming";
+    homepage = "https://github.com/darnstrom/daqp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      nim65s
+      renesat
+    ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
