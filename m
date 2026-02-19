From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upki: init at 0.1.0
Date: Thu, 19 Feb 2026 14:40:46 +0000
Message-ID: <492119.patch.80a55a04362e@nixpkgs.nixlore.dev>
In-Reply-To: <492119@nixpkgs.nixlore.dev>
References: <492119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492119/commits/80a55a04362ef5f0211c430188ddf51d901737ae
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rustls/upki/tree/main/upki

Not creating a NixOS module to set the config and
setup a timer to fetch the crlite filters at this time.
Ubuntu is leading the pack here so I would like to let them
define appropriate default values first.

```
$ curl -sw '%{certs}' https://revoked.badssl.com/ | ./result/bin/upki revocation check
CertainlyRevoked
$ curl -sw '%{certs}' https://nixos.org | ./result/bin/upki revocation check
NotRevoked
```
---
 pkgs/by-name/up/upki/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/up/upki/package.nix

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
new file mode 100644
index 000000000000..34b2ba833e8f
--- /dev/null
+++ b/pkgs/by-name/up/upki/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "upki";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "rustls";
+    repo = "upki";
+    tag = "upki-${finalAttrs.version}";
+    hash = "sha256-F+35W3lCoZ4Oq5tq2zbtBeU7lXVx9/tA3OY2UvkqsWU=";
+  };
+
+  cargoHash = "sha256-RXWeZT9c1lSVrz4J0XdxOmLmYtzwJgIQlXrvwGvkB78=";
+
+  buildAndTestSubdir = "upki";
+
+  # upki uses inta_cmd to run some integration tests
+  # It needs some help to find the binary to run
+  preCheck = ''
+    export CARGO_BIN_EXE_upki="$(pwd)"/target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/upki
+  '';
+
+  checkFlags = [
+    # Skip integration tests having some expectations on the current state of the system
+    "--skip=fetch_of_empty_manifest"
+    "--skip=full_fetch_and_incremental_update"
+    "--skip=full_fetch_and_incremental_update"
+    "--skip=full_fetch"
+    "--skip=typical_incremental_fetch_dry_run"
+    "--skip=typical_incremental_fetch"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Platform-independent browser-grade certificate infrastructure";
+    homepage = "https://github.com/rustls/upki/tree/main/upki";
+    changelog = "https://github.com/rustls/upki/releases/tag/upki-${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = [ lib.maintainers.lesuisse ];
+    mainProgram = "upki";
+  };
+})
