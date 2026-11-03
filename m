From: "Psionik K" <73710933+psionic-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratex: init at 0.1.16
Date: Tue, 03 Nov 2026 22:33:12 +0000
Message-ID: <582855.patch.0ff7c6fa1eef@nixpkgs.nixlore.dev>
In-Reply-To: <582855@nixpkgs.nixlore.dev>
References: <582855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582855/commits/0ff7c6fa1eefc9b6479c6bca6668c7416af7b2b0
X-GitHub-Login: psionic-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratex/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratex/package.nix

diff --git a/pkgs/by-name/ra/ratex/package.nix b/pkgs/by-name/ra/ratex/package.nix
new file mode 100644
index 000000000000..1d2277e8230a
--- /dev/null
+++ b/pkgs/by-name/ra/ratex/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ratex";
+  version = "0.1.16";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "erweixin";
+    repo = "RaTeX";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iSN29xs40YwRKqIYzhW4VGHbp43Izri0L4qMxPjhtQk=";
+  };
+
+  cargoHash = "sha256-Od8mvBK7eeaar23xz5rdBkZEpYVNyJlLlAns1TuLhKM=";
+
+  cargoBuildFlags = [
+    "--package=ratex-svg"
+    "--package=ratex-pdf"
+    "--package=ratex-render"
+  ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  buildFeatures = [
+    "ratex-svg/cli"
+    "ratex-svg/embed-fonts"
+    "ratex-pdf/cli"
+    "ratex-pdf/embed-fonts"
+    "ratex-render/embed-fonts"
+  ];
+
+  # Upstream binary names are too generic for a shared PATH
+  postInstall = ''
+    mv $out/bin/render $out/bin/ratex-render
+    mv $out/bin/render-svg $out/bin/ratex-svg
+    mv $out/bin/render-pdf $out/bin/ratex-pdf
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    echo '\frac{a}{b}' | $out/bin/ratex-svg --stdout | grep -q '<svg'
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "KaTeX-compatible math renderer producing SVG, PDF, and PNG from LaTeX formulas";
+    homepage = "https://github.com/erweixin/RaTeX";
+    changelog = "https://github.com/erweixin/RaTeX/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ psionic-k ];
+    mainProgram = "ratex-svg";
+  };
+})
