From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluebuild: init at 0.9.42
Date: Tue, 10 Nov 2026 16:05:26 +0000
Message-ID: <586210.patch.bf2602d9d801@nixpkgs.nixlore.dev>
In-Reply-To: <586210@nixpkgs.nixlore.dev>
References: <586210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586210/commits/bf2602d9d801c8db12f06fb7cc37436cd8f936f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a84f78f82415272439c36de39ebe5e3757b5a670)
---
 pkgs/by-name/bl/bluebuild/package.nix | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluebuild/package.nix

diff --git a/pkgs/by-name/bl/bluebuild/package.nix b/pkgs/by-name/bl/bluebuild/package.nix
new file mode 100644
index 000000000000..a2e976176fc3
--- /dev/null
+++ b/pkgs/by-name/bl/bluebuild/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  libgit2,
+  zlib,
+  zstd,
+  installShellFiles,
+  makeBinaryWrapper,
+  git,
+  gnugrep,
+  cosign,
+  skopeo,
+  stdenv,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bluebuild";
+  version = "0.9.42";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "blue-build";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aak/kKlTuv+SMU63s7okejvdCH+aIOHTE2798wTT46s=";
+  };
+
+  cargoHash = "sha256-TSkPhKPnduaOPOyqdxCvaLO+TSAwsyJROaSqO4gF0tM=";
+
+  buildFeatures = [ "v1_0_0" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    aws-lc
+    libgit2
+    zlib
+    zstd
+  ];
+
+  nativeCheckInputs = [ cosign ];
+  cargoTestFlags = [ "--workspace" ];
+
+  postInstall = ''
+    install -Dm444 -t $out/share/doc/bluebuild README.md
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd bluebuild \
+      --bash <($out/bin/bluebuild completions bash) \
+      --fish <($out/bin/bluebuild completions fish) \
+      --zsh <($out/bin/bluebuild completions zsh)
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/bluebuild \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          gnugrep
+          cosign
+          skopeo
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Build custom atomic Linux images from recipes";
+    homepage = "https://blue-build.org/";
+    changelog = "https://github.com/blue-build/cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ _4evy ];
+    mainProgram = "bluebuild";
+    platforms = lib.platforms.linux;
+  };
+})
