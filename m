From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qcbor: init at 1.6.1
Date: Tue, 21 Jul 2026 07:00:39 +0000
Message-ID: <544086.patch.6c311a88b476@nixpkgs.nixlore.dev>
In-Reply-To: <544086@nixpkgs.nixlore.dev>
References: <544086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544086/commits/6c311a88b476ab75d24e31f1a2e971e4b5f66e84
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from:
https://gitlab.com/pi-lar/neuropil/-/blob/85223b0ddccfcd492075d2368e761a6fb27f9d5f/scripts/nix/qcbor.nix
---
 pkgs/by-name/qc/qcbor/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/qc/qcbor/package.nix

diff --git a/pkgs/by-name/qc/qcbor/package.nix b/pkgs/by-name/qc/qcbor/package.nix
new file mode 100644
index 000000000000..618c5ddd6c6e
--- /dev/null
+++ b/pkgs/by-name/qc/qcbor/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+
+  disableFeatures ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qcbor";
+  version = "1.6.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "laurencelundblade";
+    repo = "QCBOR";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tpCW0YjTipdpYwgFVVV0pSb4OH3QoJSbhbb48/WhTFw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    # https://github.com/laurencelundblade/QCBOR#disabling-features
+    (lib.cmakeBool "QCBOR_DISABLE_ENCODE_USAGE_GUARDS" disableFeatures)
+    (lib.cmakeBool "QCBOR_DISABLE_INDEFINITE_LENGTH_STRINGS" disableFeatures)
+    (lib.cmakeBool "QCBOR_DISABLE_INDEFINITE_LENGTH_ARRAYS" disableFeatures)
+    (lib.cmakeBool "QCBOR_DISABLE_PREFERRED_FLOAT" disableFeatures)
+    (lib.cmakeFeature "BUILD_QCBOR_TEST" "APP")
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CBOR encoder/decoder";
+    homepage = "https://github.com/laurencelundblade/QCBOR";
+    changelog = "https://github.com/laurencelundblade/QCBOR/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "qcbor";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
