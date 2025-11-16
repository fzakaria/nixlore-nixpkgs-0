From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremor-rs: drop
Date: Sun, 16 Nov 2025 15:22:14 +0000
Message-ID: <462267.patch.4896b764bf56@nixpkgs.nixlore.dev>
In-Reply-To: <462267@nixpkgs.nixlore.dev>
References: <462267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462267/commits/4896b764bf56d0b85a6d55e34c63fdf0ac12b988
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tremor-rs/package.nix | 103 --------------------------
 pkgs/top-level/aliases.nix            |   1 +
 2 files changed, 1 insertion(+), 103 deletions(-)
 delete mode 100644 pkgs/by-name/tr/tremor-rs/package.nix

diff --git a/pkgs/by-name/tr/tremor-rs/package.nix b/pkgs/by-name/tr/tremor-rs/package.nix
deleted file mode 100644
index 58f4858ece6c..000000000000
--- a/pkgs/by-name/tr/tremor-rs/package.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  pkg-config,
-  cmake,
-  openssl,
-  fetchFromGitHub,
-  installShellFiles,
-  stdenv,
-  libiconv,
-  protobuf,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tremor";
-  version = "0.13.0-rc.33";
-
-  src = fetchFromGitHub {
-    owner = "tremor-rs";
-    repo = "tremor-runtime";
-    rev = "v${version}";
-    hash = "sha256-DoFqHKTu4CvgDYPT4vbwNvSZ/lNTdAF+wlHOOIBJKUw=";
-  };
-
-  cargoHash = "sha256-w/d/MMd5JNQMRUxRaH4Tpf4Dzh14eykG+zzuM/YrU40=";
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    installShellFiles
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
-  # relax lints to fix an error caused by invalid macro_export
-  # error: `log_error` isn't a valid `#[macro_export]` argument
-  # note: `#[deny(invalid_macro_export_arguments)]` implied by `#[deny(warnings)]`
-  postPatch = ''
-    shopt -s globstar
-    substituteInPlace **/*.rs \
-      --replace-quiet '#![deny(warnings)]' ""
-    shopt -u globstar
-  '';
-
-  # TODO export TREMOR_PATH($out/lib) variable
-  postInstall = ''
-    # Copy the standard library to $out/lib
-    cp -r ${src}/tremor-script/lib/ $out
-
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd tremor \
-      --bash <($out/bin/tremor completions bash) \
-      --fish <($out/bin/tremor completions fish) \
-      --zsh <($out/bin/tremor completions zsh)
-  '';
-
-  # OPENSSL_NO_VENDOR - If set, always find OpenSSL in the system, even if the vendored feature is enabled.
-  OPENSSL_NO_VENDOR = 1;
-
-  # needed for internal protobuf c wrapper library
-  PROTOC = "${protobuf}/bin/protoc";
-  PROTOC_INCLUDE = "${protobuf}/include";
-
-  env = lib.optionalAttrs (stdenv.system == "x86_64-darwin") {
-    RUSTFLAGS = "-C target-feature=+avx,+avx2,+sse4.2";
-  };
-
-  # tests failed on x86_64-darwin with SIGILL: illegal instruction
-  doCheck = stdenv.system != "x86_64-darwin";
-
-  checkFlags = [
-    # all try to make a network access
-    "--skip=connectors::tests::http::server::https_server_test"
-    "--skip=connectors::tests::tcp::client::tls_client"
-    "--skip=connectors::tests::udp::udp_no_bind"
-    "--skip=connectors::tests::ws::ws_client_bad_config"
-    "--skip=connectors::tests::ws::wss_server_binary_routing"
-    "--skip=connectors::tests::ws::wss_server_text_routing"
-    "--skip=connectors::utils::tls::tests::client_config"
-  ];
-
-  cargoBuildFlags = [ "-p tremor-cli" ];
-
-  meta = with lib; {
-    description = ''
-      Early stage event processing system for unstructured data with rich
-      support for structural pattern matching, filtering and transformation
-    '';
-    homepage = "https://www.tremor.rs/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      humancalico
-      happysalada
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e9d3a1646008..c0c41379fe9d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1569,6 +1569,7 @@ mapAliases {
   transmission_3_noSystemd = throw "transmission_3_noSystemd has been removed in favour of transmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
   treefmt2 = throw "'treefmt2' has been renamed to/replaced by 'treefmt'"; # Converted to throw 2025-10-27
   tremor-language-server = throw "'tremor-language-server' has been removed because it is unmaintained"; # Added 2025-11-17
+  tremor-rs = throw "'tremor-rs' has been removed because it is unmaintained"; # Added 2025-11-17
   trenchbroom = throw "trenchbroom was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   trezor_agent = throw "'trezor_agent' has been renamed to/replaced by 'trezor-agent'"; # Converted to throw 2025-10-27
   trilium-next-desktop = trilium-desktop; # Added 2025-08-30
