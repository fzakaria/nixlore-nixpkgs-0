From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] millepede-ii: init at 04-17-06
Date: Tue, 24 Nov 2026 11:41:53 +0000
Message-ID: <592532.patch.4dda9b2bb752@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/4dda9b2bb752cd1640494e2eef99b757e6b54529
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millepede-ii/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mi/millepede-ii/package.nix

diff --git a/pkgs/by-name/mi/millepede-ii/package.nix b/pkgs/by-name/mi/millepede-ii/package.nix
new file mode 100644
index 000000000000..14bc375b2b4e
--- /dev/null
+++ b/pkgs/by-name/mi/millepede-ii/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  gfortran,
+  zlib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "millepede-ii";
+  version = "04-17-06";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.desy.de";
+    owner = "claus.kleinwort";
+    repo = "millepede-ii";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-bcJQHcR6qfLsZTYOgWAeZzJKPo5mH1vq9PFlTowJ/Zs=";
+  };
+
+  nativeBuildInputs = [ gfortran ];
+  buildInputs = [ zlib ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "V"; };
+
+  meta = {
+    description = "Package for linear least squares fits with a large number of parameters";
+    homepage = "https://gitlab.desy.de/claus.kleinwort/millepede-ii";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.unix;
+  };
+})
