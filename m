From: "nescias" <nescias@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sequoia-git: init at 0.5.0
Date: Mon, 30 Mar 2026 18:43:48 +0000
Message-ID: <505071.patch.626b4ccda927@nixpkgs.nixlore.dev>
In-Reply-To: <505071@nixpkgs.nixlore.dev>
References: <505071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505071/commits/626b4ccda92763a47e6a00ed943507ed1e1d9b68
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/se/sequoia-git/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/se/sequoia-git/package.nix

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
new file mode 100644
index 000000000000..252e82f07553
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  openssl,
+  nettle,
+  sqlite,
+  pkg-config,
+  installShellFiles,
+  gnupg,
+  gitMinimal,
+  libfaketime,
+  ...
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "sequoia-git";
+  version = "0.5.0";
+
+  src = fetchFromGitLab {
+    owner = "sequoia-pgp";
+    repo = "sequoia-git";
+    rev = "v${version}";
+    hash = "sha256-7ynaz48j/ebQAZ2QxeWwkf7kFP70HKtHCv4/wGxxaVY=";
+  };
+
+  cargoHash = "sha256-+sIH4zFLewNNkpd42co2B0rLrIsde5gsBDsqSSc0HZQ=";
+
+  buildInputs = [
+    openssl.dev
+    nettle.dev
+    sqlite.dev
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    installShellFiles
+  ];
+
+  nativeCheckInputs = [
+    gnupg
+    gitMinimal
+    libfaketime
+  ];
+
+  env.ASSET_OUT_DIR = "target";
+
+  postInstall = ''
+    installManPage ${env.ASSET_OUT_DIR}/man-pages/*.1
+    installShellCompletion --bash ${env.ASSET_OUT_DIR}/shell-completions/${meta.mainProgram}.bash
+    installShellCompletion --zsh ${env.ASSET_OUT_DIR}/shell-completions/_${meta.mainProgram}
+    installShellCompletion --fish ${env.ASSET_OUT_DIR}/shell-completions/${meta.mainProgram}.fish
+  '';
+
+  meta = {
+    homepage = "https://sequoia-pgp.gitlab.io/sequoia-git";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "sq-git";
+  };
+}
