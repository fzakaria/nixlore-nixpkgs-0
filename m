From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dnsglobe: init at 0.5.0
Date: Fri, 04 Sep 2026 15:32:28 +0000
Message-ID: <559938.patch.cfdcdcde4974@nixpkgs.nixlore.dev>
In-Reply-To: <559938@nixpkgs.nixlore.dev>
References: <559938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559938/commits/cfdcdcde49745247cf5664a4b6021fddb6e528c7
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsglobe/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsglobe/package.nix

diff --git a/pkgs/by-name/dn/dnsglobe/package.nix b/pkgs/by-name/dn/dnsglobe/package.nix
new file mode 100644
index 000000000000..f0c8cd739cfc
--- /dev/null
+++ b/pkgs/by-name/dn/dnsglobe/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  libiconv,
+  pkg-config,
+  stdenv
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dnsglobe";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "514-labs";
+    repo = "dnsglobe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c5H7i7ElWj4lbzDe4+l2av87HndvCHzr8QpQgcKDLGg=";
+  };
+
+  cargoHash = "sha256-1h8zBS81hNbnYyLiqyqTQRnAaiB5t0SFnqxasAPV6DQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgram = [ "${placeholder "out"}/bin/dnsglobe" ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  meta = {
+    description = "Global DNS propagation checker TUI — watch a DNS record propagate across public resolvers worldwide, on a world map in your terminal";
+    homepage = "https://github.com/514-labs/dnsglobe";
+    changelog = "https://github.com/514-labs/dnsglobe/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [];
+    mainProgram = "dnsglobe";
+  };
+})
