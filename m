From: "theeasternfurry" <theeasternfurry@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabiql: init at 1.13.0
Date: Sat, 20 Jun 2026 04:24:07 +0000
Message-ID: <533499.patch.b87bb0c4990b@nixpkgs.nixlore.dev>
In-Reply-To: <533499@nixpkgs.nixlore.dev>
References: <533499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533499/commits/b87bb0c4990b125f5be95cddbf88428464d7e7ae
X-GitHub-Login: theeasternfurry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabiql/package.nix | 60 ++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/sa/sabiql/package.nix

diff --git a/pkgs/by-name/sa/sabiql/package.nix b/pkgs/by-name/sa/sabiql/package.nix
new file mode 100644
index 000000000000..a29570f0c293
--- /dev/null
+++ b/pkgs/by-name/sa/sabiql/package.nix
@@ -0,0 +1,60 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  rustPlatform,
+  rustc,
+  graphviz,
+  postgresql,
+  xdg-utils,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sabiql";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "riii111";
+    repo = "sabiql";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-HDaiCLu1L2aQ+9swQWWPzb9MWqI44ECf71KyhI43emk=";
+  };
+
+  cargoHash = "sha256-5o68x2pOe4ArDzPJmGI9ooqRgs8rEReSFnpT8TKItl4=";
+
+  # Upstream use latest rust version need to patch use nixpkgs version
+  postPatch = ''
+    sed -i 's/rust-version\s*=\s*".*"/rust-version = "${rustc.version}"/' Cargo.toml
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postInstall =
+    let
+      runtimePathDeps = [
+        graphviz
+        postgresql
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ];
+    in
+    ''
+      wrapProgram $out/bin/sabiql \
+        --prefix PATH : ${lib.makeBinPath runtimePathDeps}
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Fast PostgreSQL TUI written in Rust. driver-less, vim-first, with ER diagrams. No database drivers, no setup, just psql";
+    mainProgram = "sabiql";
+    homepage = "https://github.com/riii111/sabiql";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theeasternfurry ];
+  };
+})
