From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexapoda: update to 1.0.0
Date: Sat, 23 May 2026 21:32:04 +0000
Message-ID: <523470.patch.33d982d5d2f8@nixpkgs.nixlore.dev>
In-Reply-To: <523470@nixpkgs.nixlore.dev>
References: <523470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523470/commits/33d982d5d2f81cfe51356097cc6544b545a0ee1e
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the source and Cargo dependency hash to the latest stable release.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/he/hexapoda/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/he/hexapoda/package.nix

diff --git a/pkgs/by-name/he/hexapoda/package.nix b/pkgs/by-name/he/hexapoda/package.nix
new file mode 100644
index 000000000000..c533ee41e4ef
--- /dev/null
+++ b/pkgs/by-name/he/hexapoda/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hexapoda";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "simonomi";
+    repo = "hexapoda";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-UL9y7ofI9VRGbmKG2tX2Ax/So1OhemznUFPR9LOA6Os=";
+  };
+
+  cargoHash = "sha256-pfzziyjlrMFM65+ZusqXpp+utVHHV0pWE2lCZwHYiBM=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  # Build.rs script checks if these exist to actually create the completions and manpage
+  env = {
+    HEXAPODA_COMPLETIONS = "completions";
+    HEXAPODA_MANPAGE = "man";
+  };
+
+  preBuild = ''
+    mkdir -p "$HEXAPODA_COMPLETIONS" "$HEXAPODA_MANPAGE"
+  '';
+
+  postInstall = ''
+    installShellCompletion --bash completions/hexapoda.bash
+    installShellCompletion --fish completions/hexapoda.fish
+    installShellCompletion --zsh completions/_hexapoda
+    installShellCompletion --nushell completions/hexapoda.nu
+
+    installManPage man/hexapoda.1
+  '';
+
+  meta = {
+    description = "A colorful modal hex editor";
+    homepage = "https://simonomi.dev/hexapoda";
+    license = lib.licenses.gpl3Only;
+    changelog = "https://github.com/simonomi/hexapoda/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "hexapoda";
+  };
+})
