From: "Robert Richter" <robert.richter@hpi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scamper: init at 20260713
Date: Tue, 14 Jul 2026 14:41:52 +0000
Message-ID: <541818.patch.5a368e69480f@nixpkgs.nixlore.dev>
In-Reply-To: <541818@nixpkgs.nixlore.dev>
References: <541818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541818/commits/5a368e69480f41aa06222b21aca9d7f0819d71e7
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scamper/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sc/scamper/package.nix

diff --git a/pkgs/by-name/sc/scamper/package.nix b/pkgs/by-name/sc/scamper/package.nix
new file mode 100644
index 000000000000..88580e37e0b9
--- /dev/null
+++ b/pkgs/by-name/sc/scamper/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  autoreconfHook,
+  stdenv,
+  libtool,
+  fetchFromGitHub,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scamper";
+  version = "20260713";
+
+  src = fetchFromGitHub {
+    owner = "alistairking";
+    repo = "scamper";
+    rev = "0f77b971cb10b7ca821e7090ff5da1c0f1ff8393";
+    hash = "sha256-sFYYr9SUW+mRMyg9V4McCVZCWZP3xXknLcazW9ERvpI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    libtool
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "scamper -v";
+  };
+
+  meta = {
+    description = "Like its predecessor skitter, scamper is a feature-rich tool that actively probes the Internet in order to analyze topology and performance.";
+    homepage = "https://www.caida.org/catalog/software/scamper/";
+    license = lib.licenses.gpl2;
+    mainProgram = "scamper";
+    maintainers = with lib.maintainers; [ robertrichter ];
+    platforms = libtool.meta.platforms;
+  };
+})
