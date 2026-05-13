From: "rachyandco" <alexis@nymtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nym-wg-go: init at 1.29.3
Date: Wed, 13 May 2026 21:05:16 +0000
Message-ID: <519916.patch.d14fb51fbf6c@nixpkgs.nixlore.dev>
In-Reply-To: <519916@nixpkgs.nixlore.dev>
References: <519916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519916/commits/d14fb51fbf6ca367eb14f369459a787afd42fa91
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go WireGuard userspace library (libwg) used by the NymVPN client.
Built as a C static archive, consumed by the Rust nym-wg-go FFI crate
in the upcoming nym-vpn-core workspace package.

Source comes from the nymtech/nym-vpn-client monorepo at the
nym-vpn-core-v1.29.3 tag, restricting sourceRoot to wireguard/libwg.

Output layout:
  $out/lib/libwg.a
  $out/include/libwg.h
---
 pkgs/by-name/ny/nym-wg-go/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ny/nym-wg-go/package.nix

diff --git a/pkgs/by-name/ny/nym-wg-go/package.nix b/pkgs/by-name/ny/nym-wg-go/package.nix
new file mode 100644
index 000000000000..d4bb2cf03a18
--- /dev/null
+++ b/pkgs/by-name/ny/nym-wg-go/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "nym-wg-go";
+  version = "1.29.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nymtech";
+    repo = "nym-vpn-client";
+    tag = "nym-vpn-core-v${version}";
+    hash = "sha256-ZBcFC4ng/0NJvI6C/fbc7Oo2lOeiFFLpzrIUV1UNz+4=";
+  };
+
+  sourceRoot = "${src.name}/wireguard/libwg";
+
+  vendorHash = "sha256-Ql9GuKInJYnijINlbYTB1H4GVJcO9lkVnclQzzNtCqQ=";
+
+  buildPhase = ''
+    runHook preBuild
+    go build \
+      -ldflags="-buildid=" \
+      -trimpath \
+      -buildvcs=false \
+      -v \
+      -o libwg.a \
+      -buildmode c-archive \
+      .
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 libwg.a $out/lib/libwg.a
+    install -Dm644 libwg.h $out/include/libwg.h
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Go-based WireGuard userspace library for NymVPN clients";
+    longDescription = ''
+      libwg is a CGo wrapper around the AmneziaWG fork of wireguard-go,
+      built as a C static archive. It exposes a small C API consumed by
+      the Rust nym-wg-go crate, which in turn is used by nym-vpnd to
+      provide WireGuard userspace tunneling without a kernel module.
+    '';
+    homepage = "https://github.com/nymtech/nym-vpn-client";
+    changelog = "https://github.com/nymtech/nym-vpn-client/releases/tag/nym-vpn-core-v${version}";
+    license = with lib.licenses; [
+      gpl3Only
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ rachyandco ];
+    platforms = lib.platforms.linux;
+  };
+}
