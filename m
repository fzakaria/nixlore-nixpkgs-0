From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltesniffer: init at 2.1.0
Date: Tue, 11 Aug 2026 15:43:58 +0000
Message-ID: <551536.patch.587a21df70e3@nixpkgs.nixlore.dev>
In-Reply-To: <551536@nixpkgs.nixlore.dev>
References: <551536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551536/commits/587a21df70e36235872c04f0b785da0a60e8b49b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltesniffer/package.nix | 57 ++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/lt/ltesniffer/package.nix

diff --git a/pkgs/by-name/lt/ltesniffer/package.nix b/pkgs/by-name/lt/ltesniffer/package.nix
new file mode 100644
index 000000000000..a220361c9389
--- /dev/null
+++ b/pkgs/by-name/lt/ltesniffer/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  mkl,
+  uhd,
+  glib,
+  srsran,
+  soapysdr,
+  libbladeRF,
+  boost,
+  fftwFloat,
+  libsysprof-capture,
+  pcre2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ltesniffer";
+  version = "2.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SysSec-KAIST";
+    repo = "LTESniffer";
+    tag = "LTESniffer-v${finalAttrs.version}";
+    hash = "sha256-s5w8v5nrAv2IK4rv7aukcDAXrol5P3wfWceSkCOGEAc=";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+
+    "-DCMAKE_PROJECT_NAME=ltesniffer"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    mkl
+    uhd
+    glib
+    srsran
+    soapysdr
+    libbladeRF
+    boost
+    fftwFloat
+    libsysprof-capture
+    pcre2
+  ];
+
+  meta = {
+    description = "Open-source LTE Downlink/Uplink Eavesdropper";
+    homepage = "https://github.com/SysSec-KAIST/LTESniffer";
+    license = lib.licenses.agpl3Only;
+  };
+})
