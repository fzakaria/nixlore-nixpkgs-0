From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] librice: init at 0.3.0
Date: Mon, 23 Mar 2026 15:53:03 +0000
Message-ID: <502692.patch.9bfba662fbbe@nixpkgs.nixlore.dev>
In-Reply-To: <502692@nixpkgs.nixlore.dev>
References: <502692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502692/commits/9bfba662fbbe99fd00fd24158bd5343f98ced7a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is needed as a dependency to enable experimental features for webkitgtk.

(cherry picked from commit 53d7baf0009fe47fa6f4f197e0c2e1c129c0d3a3)
---
 pkgs/by-name/li/librice/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/li/librice/package.nix

diff --git a/pkgs/by-name/li/librice/package.nix b/pkgs/by-name/li/librice/package.nix
new file mode 100644
index 000000000000..464ccad81ed0
--- /dev/null
+++ b/pkgs/by-name/li/librice/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  buildPackages,
+  cargo-c,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "librice";
+  # Cannot bump to 0.4.0 because it breaks webkitgtk_4_1's enableExperimental build.
+  # /build/webkitgtk-2.52.1/Source/WebCore/platform/rice/GRefPtrRice.h:34:47: error: use of undeclared identifier 'rice_turn_config_ref'; did you mean 'rice_turn_config_free'?
+  # 34 | WTF_DEFINE_GREF_TRAITS_INLINE(RiceTurnConfig, rice_turn_config_ref, rice_turn_config_unref)
+  #    |                                               ^~~~~~~~~~~~~~~~~~~~
+  #    |                                               rice_turn_config_free
+  # Unpin when https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-50/elements/sdk/librice.bst moves to newer version.
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "ystreet";
+    repo = "librice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CM+YoeVdWfnT/RjkHP0ILwMOkFEylFaN83B71r+S5Ik=";
+  };
+
+  cargoHash = "sha256-GNqzAFAnOYP5tCE4qb9F9XAlinX1xV4QyBWJjqXb5VE=";
+
+  nativeBuildInputs = [
+    cargo-c
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  postInstall = ''
+    for p in rice-proto rice-io; do
+      ${buildPackages.rust.envVars.setEnv} cargo cinstall -p ''${p} -j $NIX_BUILD_CORES --release \
+        --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
+    done
+  '';
+
+  # All tests require network calls
+  doCheck = false;
+
+  meta = {
+    description = "A (sans-IO) implementation of ICE (RFC8445) protocol written in Rust";
+    homepage = "https://github.com/ystreet/librice";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ azban ];
+  };
+})
