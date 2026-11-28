From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fireperf: init at 0.4.0
Date: Sat, 28 Nov 2026 04:11:05 +0000
Message-ID: <594448.patch.ada5f811ab25@nixpkgs.nixlore.dev>
In-Reply-To: <594448@nixpkgs.nixlore.dev>
References: <594448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594448/commits/ada5f811ab25ac3e81286aecb51358b2c2d3142f
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fireperf/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/fi/fireperf/package.nix

diff --git a/pkgs/by-name/fi/fireperf/package.nix b/pkgs/by-name/fi/fireperf/package.nix
new file mode 100644
index 000000000000..1624115ce33c
--- /dev/null
+++ b/pkgs/by-name/fi/fireperf/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  intltool,
+  asciidoc,
+  docbook-xsl-nons,
+  libxslt,
+  pkg-config,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fireperf";
+  version = "0.4.0";
+
+  src = fetchurl {
+    url = "https://source.ipfire.org/releases/fireperf/fireperf-${finalAttrs.version}.tar.xz";
+    hash = "sha256-u2PeTp2xPHLYGzv3l+6B1ruuCk+rRV9xINPHLWi1G4M=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    ncurses
+  ];
+
+  nativeBuildInputs = [
+    intltool
+    asciidoc
+    docbook-xsl-nons
+    libxslt
+    pkg-config
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Network benchmarking tool that tests what is in between, like a firewall";
+    homepage = "https://www.ipfire.org/fireperf";
+    downloadPage = "https://source.ipfire.org/releases/fireperf/";
+    changelog = "https://git.ipfire.org/?p=fireperf.git;a=log";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ VZstless ];
+    # darwin cannot find <sys/epoll.h>, which is fireperf's only IO backend.
+    platforms = lib.platforms.linux;
+  };
+})
