From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] depthcharge-tools: init at 0.6.4
Date: Sun, 10 May 2026 22:11:24 +0000
Message-ID: <518867.patch.273396819536@nixpkgs.nixlore.dev>
In-Reply-To: <518867@nixpkgs.nixlore.dev>
References: <518867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518867/commits/2733968195368b4d25a36389d345b4d853dc1128
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthcharge-tools/package.nix | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/de/depthcharge-tools/package.nix

diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
new file mode 100644
index 000000000000..48c7b1e3c9c2
--- /dev/null
+++ b/pkgs/by-name/de/depthcharge-tools/package.nix
@@ -0,0 +1,68 @@
+{
+  bzip2,
+  dtc,
+  fetchFromGitLab,
+  gzip,
+  lib,
+  lz4,
+  lzop,
+  makeWrapper,
+  nix-update-script,
+  python3Packages,
+  ubootTools,
+  vboot-utils,
+  xz,
+  zstd,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "depthcharge-tools";
+  version = "0.6.4";
+  src = fetchFromGitLab {
+    domain = "gitlab.postmarketos.org";
+    owner = "postmarketOS";
+    repo = "depthcharge-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-McnBtc0UpatKO4XBnMOHf2L8xxcrsRM/5DCbmAmfA1o=";
+  };
+
+  pyproject = true;
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    importlib-resources
+    importlib-metadata
+    packaging
+  ];
+
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [
+      bzip2
+      dtc
+      gzip
+      lz4
+      lzop
+      ubootTools
+      vboot-utils
+      xz
+      zstd
+    ]}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tools to manage the Chrome OS bootloader";
+    homepage = "https://gitlab.postmarketos.org/postmarketOS/depthcharge-tools";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.ninelore ];
+    mainProgram = "depthchargectl";
+  };
+})
