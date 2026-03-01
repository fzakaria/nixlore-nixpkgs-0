From: "Apollon Tsikas" <apollontsikas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluvio: init at 0.18.1
Date: Sun, 01 Mar 2026 16:36:49 +0000
Message-ID: <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
In-Reply-To: <495549@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549/commits/ff369314596628aba66121d8ea68658d503cfb00
X-GitHub-Login: aporro1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fluvio: use gitMinimal instead of bash mock

comment correction
---
 pkgs/by-name/fl/fluvio/package.nix | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluvio/package.nix

diff --git a/pkgs/by-name/fl/fluvio/package.nix b/pkgs/by-name/fl/fluvio/package.nix
new file mode 100644
index 000000000000..8b532086e941
--- /dev/null
+++ b/pkgs/by-name/fl/fluvio/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  perl,
+  kubernetes-helm,
+  gitMinimal,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluvio-cli";
+  version = "0.18.1";
+
+  src = fetchFromGitHub {
+    owner = "fluvio-community";
+    repo = "fluvio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7kGMOAzBGrMOMj4Fyvy9xVwTGEkee5W7JAldbyTV298=";
+  };
+
+  cargoHash = "sha256-OAw/nftF63WyE3E+zaVCYYXh37p6HB0ib7WModfXKBA=";
+
+  nativeBuildInputs = [
+    # Necessary because of a hard dependency to the openssl-src rust crate
+    perl
+    kubernetes-helm
+    installShellFiles
+    # Needed by build.rs scripts
+    gitMinimal
+  ];
+
+  cargoBuildFlags = [
+    "-p"
+    "fluvio-cli"
+    "-p"
+    "fluvio-run"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "fluvio-cli"
+    "-p"
+    "fluvio-run"
+  ];
+
+  # Patch to make cargoAuditable work
+  postPatch = ''
+    substituteInPlace crates/fluvio-cli-common/Cargo.toml \
+      --replace-fail '"dep:fluvio-sc-schema"' '"fluvio-sc-schema"'
+  '';
+
+  # asset generation
+  preBuild = ''
+    make -C k8-util/helm package
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd fluvio \
+      --bash <($out/bin/fluvio completions bash) \
+      --fish <($out/bin/fluvio completions fish) \
+      --zsh <($out/bin/fluvio completions zsh)
+  '';
+
+  meta = {
+    description = "Event stream processing for developers";
+    homepage = "https://fluvio.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aporro ];
+    mainProgram = "fluvio";
+    platforms = lib.platforms.unix;
+  };
+})
