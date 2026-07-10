From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woxi: init at 0.2.0
Date: Fri, 10 Jul 2026 14:30:43 +0000
Message-ID: <540375.patch.d5ee1a99f466@nixpkgs.nixlore.dev>
In-Reply-To: <540375@nixpkgs.nixlore.dev>
References: <540375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540375/commits/d5ee1a99f46660eea370dca0442df96bf75378ad
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woxi/package.nix | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/wo/woxi/package.nix

diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
new file mode 100644
index 000000000000..6347b29283ba
--- /dev/null
+++ b/pkgs/by-name/wo/woxi/package.nix
@@ -0,0 +1,63 @@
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
+  enableParallelBuilding = true;
+
+  # https://github.com/ad-si/Woxi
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
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      Dietr1ch
+    ];
+    mainProgram = "woxi";
+    platforms = lib.platforms.unix;
+  };
+})
