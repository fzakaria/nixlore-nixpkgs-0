From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woxi: init at 0.2.0
Date: Fri, 24 Jul 2026 20:22:28 +0000
Message-ID: <545375.patch.4b18d57bbdb8@nixpkgs.nixlore.dev>
In-Reply-To: <545375@nixpkgs.nixlore.dev>
References: <545375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545375/commits/4b18d57bbdb8e85e71348a9d0be6f50c5d0c31fd
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged [woxi](https://woxi.ad-si.com/). It runs tests and has a working update-script setup.

---

Originally proposed as #540375, but had to recreate it after nuking my corrupted NixOS fork
---
 pkgs/by-name/wo/woxi/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/wo/woxi/package.nix

diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
new file mode 100644
index 000000000000..076eb8fedbe7
--- /dev/null
+++ b/pkgs/by-name/wo/woxi/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+  makeBinaryWrapper,
+  curl,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "woxi";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ad-si";
+    repo = "Woxi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iXRor0LU17ZDyFCXYwUz3vNp6+YbCpNDmnbTX/gof/s=";
+  };
+
+  cargoHash = "sha256-8FuiCitjDuWOkx06H0qjxHcPtc/F2tlaeaRwIznuWWc=";
+
+  useNextest = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    curl
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/woxi \
+      --prefix PATH : ${lib.makeBinPath [ curl ]}
+  '';
+
+  # NOTE: `SetDirectory[]` tests look up the $HOME directory.
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  meta = {
+    description = "Wolfram Language interpreter implemented in Rust";
+    homepage = "https://woxi.ad-si.com/";
+    downloadPage = "https://github.com/ad-si/Woxi";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      Dietr1ch
+    ];
+    mainProgram = "woxi";
+    platforms = lib.platforms.unix;
+  };
+})
