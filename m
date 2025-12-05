From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradioPackages.gr-difi: init at 0-unstable-2025-08-16
Date: Fri, 05 Dec 2025 05:27:35 +0000
Message-ID: <468013.patch.02d1a5335f10@nixpkgs.nixlore.dev>
In-Reply-To: <468013@nixpkgs.nixlore.dev>
References: <468013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468013/commits/02d1a5335f10ef44ed0fcba841e3e49dfbd1d645
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the out-of-tree module for DIFI support in gnuradio.
---
 .../gnuradio-modules/gr-difi/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/gnuradio-packages.nix          |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/gnuradio-modules/gr-difi/default.nix

diff --git a/pkgs/development/gnuradio-modules/gr-difi/default.nix b/pkgs/development/gnuradio-modules/gr-difi/default.nix
new file mode 100644
index 000000000000..2c6835de897b
--- /dev/null
+++ b/pkgs/development/gnuradio-modules/gr-difi/default.nix
@@ -0,0 +1,53 @@
+{
+  boost,
+  cmake,
+  fetchFromGitHub,
+  gmp,
+  gnuradio,
+  lib,
+  mkDerivation,
+  pkg-config,
+  python,
+  spdlog,
+  unstableGitUpdater,
+}:
+
+mkDerivation {
+  pname = "gr-difi";
+  version = "0-unstable-2025-08-16";
+
+  src = fetchFromGitHub {
+    owner = "DIFI-Consortium";
+    repo = "gr-difi";
+    rev = "330dd7f245f840903d034603850222a08c5a7c66";
+    hash = "sha256-zztnTaeYEWw9OAvgvy99aoj5UiJ/dOKQQWF+7Lfp59A=";
+  };
+
+  buildInputs = [
+    boost
+    gmp
+    gnuradio
+    spdlog
+  ]
+  ++ lib.optionals (gnuradio.hasFeature "python-support") [
+    python.pkgs.pybind11
+    python.pkgs.numpy
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "GNU Radio Digital Intermediate Frequency Interoperability (DIFI) Out of Tree Module";
+    homepage = "https://github.com/DIFI-Consortium/gr-difi";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jmbaur ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index 52216f915f27..ab5d648064aa 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -49,5 +49,6 @@ lib.makeScope newScope (
 
     fosphor = callPackage ../development/gnuradio-modules/fosphor/default.nix { };
 
+    gr-difi = callPackage ../development/gnuradio-modules/gr-difi/default.nix { };
   }
 )
