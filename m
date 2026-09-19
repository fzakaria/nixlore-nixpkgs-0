From: "Bricked" <rocket@bricked.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crx3rs: init at 0.2.1
Date: Sat, 19 Sep 2026 08:41:20 +0000
Message-ID: <564837.patch.a6878862cb8e@nixpkgs.nixlore.dev>
In-Reply-To: <564837@nixpkgs.nixlore.dev>
References: <564837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564837/commits/a6878862cb8edf6edb8ec6ddcfab47ac65b5f058
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs currently only offers go-crx3 for working with CRX3 files, which
is getting bloated with features such as MCP. The [crx3rs][repo] package
is added as a relatively lightweight CLI for this purpose. This enables
efforts to package custom Chrome extensions in Nix such as
https://github.com/nix-community/stylix/pull/2506.

[repo]: https://github.com/imishinist/crx3-rs
---
 pkgs/by-name/cr/crx3rs/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/cr/crx3rs/package.nix

diff --git a/pkgs/by-name/cr/crx3rs/package.nix b/pkgs/by-name/cr/crx3rs/package.nix
new file mode 100644
index 000000000000..7819f8f14f6f
--- /dev/null
+++ b/pkgs/by-name/cr/crx3rs/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  protobuf,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "crx3rs";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "imishinist";
+    repo = "crx3-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ajYuW9FfYzF7nbszXAS9KhhFGZcJoXGk34uaPKGeWLs=";
+  };
+
+  cargoHash = "sha256-e+sVyE2O1iYDOgN/vJfH2gwLE87T3E0TF7RdeCTLHhg=";
+
+  env.PROTOC = lib.getExe' protobuf "protoc";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for working with Chrome extensions in the CRX3 format";
+    homepage = "https://github.com/imishinist/crx3-rs";
+    license = lib.licenses.mit;
+    mainProgram = "crx3rs";
+    maintainers = [ lib.maintainers.bricked ];
+    platforms = lib.platforms.all;
+  };
+})
