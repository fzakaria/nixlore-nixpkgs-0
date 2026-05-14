From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grokmirror: init at 2.0.12
Date: Thu, 14 May 2026 11:50:08 +0000
Message-ID: <520082.patch.827590f80cb2@nixpkgs.nixlore.dev>
In-Reply-To: <520082@nixpkgs.nixlore.dev>
References: <520082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520082/commits/827590f80cb2b6f9243944800aaea69fe9d9f802
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Framework to smartly mirror git repositories.
---
 pkgs/by-name/gr/grokmirror/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gr/grokmirror/package.nix

diff --git a/pkgs/by-name/gr/grokmirror/package.nix b/pkgs/by-name/gr/grokmirror/package.nix
new file mode 100644
index 000000000000..866758d91267
--- /dev/null
+++ b/pkgs/by-name/gr/grokmirror/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "grokmirror";
+  version = "2.0.12";
+  format = "setuptools";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mricon";
+    repo = "grokmirror";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4UwVcE5IYUmAkgbLTFg5Rw5yZUZWkok3iw7LO8pplV4=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    packaging
+    requests
+  ];
+
+  meta = {
+    homepage = "https://github.com/mricon/grokmirror";
+    description = "Framework to smartly mirror git repositories";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ maxmosk ];
+  };
+})
