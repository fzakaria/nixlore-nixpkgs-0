From: "MultisampledNight" <contact@multisamplednight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lofreq: init at 2.1.5
Date: Mon, 25 Aug 2025 21:14:23 +0000
Message-ID: <436891.patch.c706f92f875a@nixpkgs.nixlore.dev>
In-Reply-To: <436891@nixpkgs.nixlore.dev>
References: <436891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436891/commits/c706f92f875a7ea29faa4ed90b9b2233487615db
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lofreq/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/lo/lofreq/package.nix

diff --git a/pkgs/by-name/lo/lofreq/package.nix b/pkgs/by-name/lo/lofreq/package.nix
new file mode 100644
index 000000000000..025e6154977c
--- /dev/null
+++ b/pkgs/by-name/lo/lofreq/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  autoreconfHook,
+  htslib,
+  python3,
+  zlib,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lofreq";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "CSB5";
+    repo = "lofreq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dA2B3dCD6LbJ1hS87XVR442GJc2B4WhcO1PJV4fNWmM=";
+
+    postFetch = ''
+      # just .tar.gz'd tag archives -- too large for no use with keeping
+      rm -rf dist
+    '';
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+  buildInputs = [
+    htslib
+    python3
+    zlib
+  ];
+
+  configureFlags = [
+    # entirely optional -- extremely useful but:
+    # would depend on PyVCF which was removed in #232816 due to using 2to3
+    "--disable-tools"
+  ];
+
+  # does have tests, but those rely on some `data` directory i can't seem to find
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "lofreq";
+    description = "Sensitive variant calling from sequencing data";
+    homepage = "https://csb5.github.io/lofreq/";
+    license = lib.licenses.mit;
+
+    maintainers = with lib.maintainers; [
+      multisn8
+    ];
+  };
+})
