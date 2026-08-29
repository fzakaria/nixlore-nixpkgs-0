From: "gitRaiku" <raraiku@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] prjpeppercorn: init at 1.13
Date: Sat, 29 Aug 2026 21:30:25 +0000
Message-ID: <557828.patch.94bf1533a6a8@nixpkgs.nixlore.dev>
In-Reply-To: <557828@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828/commits/94bf1533a6a8b4872775bfdd0d4c3aa3c807cbbe
X-GitHub-Login: gitRaiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prjpeppercorn/package.nix | 46 +++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pr/prjpeppercorn/package.nix

diff --git a/pkgs/by-name/pr/prjpeppercorn/package.nix b/pkgs/by-name/pr/prjpeppercorn/package.nix
new file mode 100644
index 000000000000..b11b6d3600c7
--- /dev/null
+++ b/pkgs/by-name/pr/prjpeppercorn/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  boost,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prjpeppercorn";
+  version = "1.13";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "YosysHQ";
+    repo = "prjpeppercorn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vlwb/lWVUUdI95GPE887jque7WmNWtBSxSIRcK6k7cU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libgm";
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "STATIC_BUILD" false)
+  ];
+
+  doCheck = true;
+
+  strictDeps = true;
+
+  meta = {
+    description = "Documentation and tools for Gatemate FPGA parts";
+    longDescription = ''
+      Project Peppercorn aims to integrate Gatemate FPGA parts into
+      the nextpnr workflow.
+    '';
+    homepage = "https://github.com/YosysHQ/prjpeppercorn";
+    license = lib.licenses.isc;
+    mainProgram = "gmpack";
+    platforms = lib.platforms.all;
+  };
+})
