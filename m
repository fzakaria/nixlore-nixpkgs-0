From: "Rhys Tumelty" <rhys@tumelty.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usagi: init at 1.3.0
Date: Mon, 17 Aug 2026 15:04:20 +0000
Message-ID: <553663.patch.176dded7f736@nixpkgs.nixlore.dev>
In-Reply-To: <553663@nixpkgs.nixlore.dev>
References: <553663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553663/commits/176dded7f7362dd078b856c1fdb0a184474cdfa3
X-GitHub-Login: ChickenChunk579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usagi/package.nix | 83 +++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/us/usagi/package.nix

diff --git a/pkgs/by-name/us/usagi/package.nix b/pkgs/by-name/us/usagi/package.nix
new file mode 100644
index 000000000000..02e7d06ceee0
--- /dev/null
+++ b/pkgs/by-name/us/usagi/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+  pkg-config,
+  zlib,
+  cmake,
+
+  nix-update-script,
+  versionCheckHook,
+
+  libx11,
+  libxrandr,
+  libxinerama,
+  libxcursor,
+  libxi,
+  libglvnd,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "usagi";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "brettchalupa";
+    repo = "usagi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bGGcbkQIsJwRHhg0pizwq0Xfo11TkfTz1OWKke8Aj4E=";
+  };
+
+  cargoHash = "sha256-Tymk8PwkKumfMSR06CmiQ47nnldWuSiNwMwCyEwXgEs=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxrandr
+    libxinerama
+    libxcursor
+    libxi
+    libglvnd
+  ];
+
+  checkFlags = [
+    # skip tests that require networking
+    "--skip=templates::tests::download_errors_on_404_with_status_and_url"
+    "--skip=templates::tests::download_then_extract_then_locate_round_trip"
+    "--skip=templates::tests::download_with_verify_errors_on_hash_mismatch"
+    "--skip=templates::tests::download_with_verify_errors_when_sidecar_missing"
+    "--skip=templates::tests::download_with_verify_passes_when_sidecar_matches"
+    "--skip=templates::tests::download_writes_response_body_to_dest"
+    "--skip=templates::tests::ensure_cached_fetches_extracts_on_cold_cache"
+    "--skip=templates::tests::ensure_cached_forces_redownload_when_no_cache"
+    "--skip=templates::tests::ensure_cached_surfaces_404_with_helpful_hint"
+  ];
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux "patchelf --add-rpath ${
+    lib.makeLibraryPath [ libglvnd ]
+  } $out/bin/usagi";
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "2D game engine for making pixel art games in Lua 5.5";
+    homepage = "https://usagiengine.com";
+    changelog = "https://usagiengine.com/changelog";
+    license = lib.licenses.unlicense;
+    mainProgram = "usagi";
+    maintainers = with lib.maintainers; [ chickenchunk ];
+  };
+})
