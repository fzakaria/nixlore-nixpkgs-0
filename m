From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] inmarsatc: init at 0-unstable-2023-07-10
Date: Mon, 06 Jul 2026 16:31:21 +0000
Message-ID: <539009.patch.dded64263565@nixpkgs.nixlore.dev>
In-Reply-To: <539009@nixpkgs.nixlore.dev>
References: <539009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539009/commits/dded642635658d66aef7c0e9ba6064625de1875d
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inmarsatc/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/in/inmarsatc/package.nix

diff --git a/pkgs/by-name/in/inmarsatc/package.nix b/pkgs/by-name/in/inmarsatc/package.nix
new file mode 100644
index 000000000000..c1ff54c4e6b3
--- /dev/null
+++ b/pkgs/by-name/in/inmarsatc/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenv.mkDerivation {
+  pname = "inmarsatc";
+  version = "0-unstable-2023-07-10";
+
+  src = fetchFromGitHub {
+    owner = "cropinghigh";
+    repo = "inmarsatc";
+    rev = "cda1242e79981d71cd8608e971c8dbc691942b10";
+    hash = "sha256-UCmdHR9bSr1x4G0OP7n+o6pdS1thTl9hzH7YMykSiGw=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "C++ library with functions to receive Inmarsat-C signals";
+    homepage = "https://github.com/cropinghigh/inmarsatc";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.nekowinston ];
+    platforms = lib.platforms.linux;
+  };
+}
