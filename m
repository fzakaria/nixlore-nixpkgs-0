From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dctrl-tools: init 2.24-2
Date: Fri, 03 Oct 2025 22:48:43 +0000
Message-ID: <448359.patch.52edad82ae29@nixpkgs.nixlore.dev>
In-Reply-To: <448359@nixpkgs.nixlore.dev>
References: <448359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448359/commits/52edad82ae294e778b86468abc247cfd275320b1
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dctrl-tools/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/dc/dctrl-tools/package.nix

diff --git a/pkgs/by-name/dc/dctrl-tools/package.nix b/pkgs/by-name/dc/dctrl-tools/package.nix
new file mode 100644
index 000000000000..4ca142fa7c16
--- /dev/null
+++ b/pkgs/by-name/dc/dctrl-tools/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  gettext,
+  perlPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dctrl-tools";
+  version = "2.24-2";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = "dctrl-tools";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-QTKOoZbsYgWnU0bapVE/CjiI20g7ZhB2MhEPd1z/wNE=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    perlPackages.Po4a
+  ];
+
+  preConfigure = ''
+    export CFLAGS="-g -O2 -Wall -Wextra" # We remove -Werror from the flags
+    substituteInPlace GNUmakefile --replace-fail "/usr/local" "$out"
+  '';
+
+  meta = {
+    description = "Command-line tools to process Debian package information";
+    homepage = "https://salsa.debian.org/debian/dctrl-tools";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ skohtv ];
+  };
+})
