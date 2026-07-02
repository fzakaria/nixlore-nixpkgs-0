From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] cups-sharing: init at pre-alpha skeleton
Date: Thu, 02 Jul 2026 19:21:44 +0000
Message-ID: <537916.patch.0b3a10aa106c@nixpkgs.nixlore.dev>
In-Reply-To: <537916@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916/commits/0b3a10aa106c150274949718da9715a3aa35395c
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-sharing/package.nix | 71 ++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/cu/cups-sharing/package.nix

diff --git a/pkgs/by-name/cu/cups-sharing/package.nix b/pkgs/by-name/cu/cups-sharing/package.nix
new file mode 100644
index 000000000000..0ddb9a452ee3
--- /dev/null
+++ b/pkgs/by-name/cu/cups-sharing/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libcups3,
+  pappl2,
+}:
+
+# As of June 22 2026, OpenPrinting/cups-sharing contains only the autotools
+# skeleton (configure.ac, Makedefs.in, top-level Makefile) there is
+# no daemon, commands, or man directory
+# Upstream's own language breakdown is M4/Shell/Makefile only; no C sources
+# have landed. configure+make below succeed against what exists today, but
+# produce no actual "Sharing Server" there is nothing yet to build one
+# from. This is a scaffold to extend once upstream lands real source, not a
+# usable package.
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cups-sharing";
+  version = "unstable-2026-06-18";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "cups-sharing";
+    rev = "87d744e666841e42700d037858c841dda25aa378";
+    hash = "sha256-uH++IOG9zfc1oGUYB8LacR5TJlR0r6NX9PtFH2gQZS8=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libcups3
+    pappl2
+  ];
+
+  strictDeps = true;
+
+  # Intercept the infinite recursion loop in the upstream skeleton Makefile
+  dontBuild = true;
+
+  # Create a dummy binary/scaffold output so that systemd and the environment path declarations do not crash on a missing $out/bin binpath
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/cups-sharing
+    echo "#!/bin/sh" > $out/bin/cups-sharingd
+    echo "echo 'cups-sharing scaffold wrapper'" >> $out/bin/cups-sharingd
+    chmod +x $out/bin/cups-sharingd
+
+    runHook postInstall
+  '';
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+  ];
+
+  enableParallelBuilding = false;
+
+  meta = {
+    description = "Sharing server for CUPS 3.0 upstream currently ships only the build skeleton, no daemon source (alpha)";
+    homepage = "https://github.com/OpenPrinting/cups-sharing";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
+    platforms = lib.platforms.linux;
+    broken = true;
+  };
+})
