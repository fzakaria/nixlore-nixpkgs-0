From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosh: init at 0.4.0
Date: Tue, 29 Sep 2026 16:22:41 +0000
Message-ID: <568314.patch.5b6f34782042@nixpkgs.nixlore.dev>
In-Reply-To: <568314@nixpkgs.nixlore.dev>
References: <568314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568314/commits/5b6f34782042cc031f58717cd8cd543184ca99fb
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosh/package.nix | 74 ++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/co/cosh/package.nix

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
new file mode 100644
index 000000000000..8abeb32f3aef
--- /dev/null
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosh";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tomhrr";
+    repo = "cosh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5BZgSTKb2Mj20JSyYEYUAgCc6cuImI0Yw0BGx8rSRp0=";
+  };
+
+  cargoHash = "sha256-TkplRyPkJLcj4ynGB1BfOHdpk2U+MkHV6ctVsLO5Nuw=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  # Makefile expects the binary at target/release/cosh, but the already-ran
+  # cargoBuildHook builds with --target, so the binary ends up @
+  # target/<triple>/release/cosh; symlinking to avoid a second full `cargo
+  # build` (which would lack cargoBuildHook flags). However, running the
+  # Makefile means we don’t need to manually specify or compile *.ch
+  # files — which allows this package definition to just build upstream’s
+  # expected setup.
+  postBuild = ''
+    cosh_bin=$(find target -name cosh -type f -executable | head -n 1)
+    mkdir -p "target/release"
+    ln -sf "$PWD/$cosh_bin" target/release/cosh
+    make all prefix="$out"
+  '';
+
+  # Tests require:
+  # • /etc/resolv.conf (VM::new panics without)
+  # • PostgreSQL/MySQL services for some DB tests
+  doCheck = false;
+
+  postInstall = ''
+    make install prefix="$out"
+    mkdir -p "$doc/share/cosh"
+    cp -Tr doc/ "$doc/share/cosh"
+  '';
+
+  meta = {
+    description = "Concatenative command-line shell";
+    mainProgram = "cosh";
+    homepage = "https://github.com/tomhrr/cosh";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+})
