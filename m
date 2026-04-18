From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vtzero: init at 1.2.0
Date: Sat, 18 Apr 2026 14:41:50 +0000
Message-ID: <511163.patch.9130eaa9acfc@nixpkgs.nixlore.dev>
In-Reply-To: <511163@nixpkgs.nixlore.dev>
References: <511163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511163/commits/9130eaa9acfc6a97d2baaf1cb2e7967f0f9c9b51
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtzero/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/vt/vtzero/package.nix

diff --git a/pkgs/by-name/vt/vtzero/package.nix b/pkgs/by-name/vt/vtzero/package.nix
new file mode 100644
index 000000000000..811c334a15e5
--- /dev/null
+++ b/pkgs/by-name/vt/vtzero/package.nix
@@ -0,0 +1,35 @@
+{ lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  protozero,
+  ctestCheckHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vtzero";
+  version = "1.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mapbox";
+    repo = "vtzero";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-lT9H2dlFPT12CcSj9DzZLKvqX4tu8DsZxLEhms0c3g8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ protozero ];
+
+  doCheck = true;
+  nativeCheckInputs = [ ctestCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/mapbox/vtzero";
+    changelog = "https://github.com/mapbox/vtzero/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.erictapen ];
+  };
+})
