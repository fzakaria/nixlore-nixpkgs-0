From: "Michel Jung" <michel.jung89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tagmail: init at 0.6.0
Date: Mon, 30 Nov 2026 12:42:10 +0000
Message-ID: <595545.patch.b5a5fbc495b1@nixpkgs.nixlore.dev>
In-Reply-To: <595545@nixpkgs.nixlore.dev>
References: <595545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595545/commits/b5a5fbc495b143d7baa8eae8a591fbcb50b8fe38
X-GitHub-Login: micheljung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-sonnet-5-5
---
 pkgs/by-name/ta/tagmail/package.nix | 106 ++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/ta/tagmail/package.nix

diff --git a/pkgs/by-name/ta/tagmail/package.nix b/pkgs/by-name/ta/tagmail/package.nix
new file mode 100644
index 000000000000..0f0f38fca142
--- /dev/null
+++ b/pkgs/by-name/ta/tagmail/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nodejs,
+  pkg-config,
+  sqlite,
+  zstd,
+  pnpm_12,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+  nix-update-script,
+}:
+
+let
+  pnpm = pnpm_12;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tagmail";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "micheljung";
+    repo = "tagmail";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OG6oQe0PfEoUncu4uBDoZY9jo/qb9R3JNUFPJek8abQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace Cargo.toml --replace-fail 'rust-version = "1.100"' 'rust-version = "1.99"'
+  '';
+
+  cargoHash = "sha256-UVi38Uy9oROlHcV1IPsnlYdZ7NE6cKzl9bczyp4Y0zU=";
+  cargoBuildFlags = [
+    "--package"
+    "tagmail-api-server"
+  ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
+  # The bundled jemalloc is compiled with the allocator settings from .cargo/config.toml
+  preBuild = ''
+    unset JEMALLOC_OVERRIDE
+  '';
+
+  doCheck = false;
+
+  web = stdenv.mkDerivation {
+    pname = "tagmail-web";
+    inherit (finalAttrs) version src;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm
+      pnpmConfigHook
+    ];
+    pnpmWorkspaces = [ "@tagmail/web..." ];
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs.web)
+        pname
+        version
+        src
+        pnpmWorkspaces
+        ;
+      inherit pnpm;
+      fetcherVersion = 4;
+      hash = "sha256-sHCRm1ZUa/7MZmSZi92GVUAdEcrAH/hmc6JsFd1sSek=";
+    };
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm --filter @tagmail/web exec svelte-kit sync
+      pnpm --filter @tagmail/web build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r web/build $out
+      runHook postInstall
+    '';
+  };
+
+  # The server serves `web` next to its binary
+  postInstall = ''
+    ln -s ${finalAttrs.web} $out/bin/web
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Self-hosted Gmail-like IMAP client: sync server and web app";
+    homepage = "https://github.com/micheljung/tagmail";
+    changelog = "https://github.com/micheljung/tagmail/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "tagmail-server";
+    maintainers = with lib.maintainers; [ micheljung ];
+    platforms = lib.platforms.linux;
+  };
+})
