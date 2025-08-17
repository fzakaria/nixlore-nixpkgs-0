From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lelwel: init at 0.10.0
Date: Sun, 17 Aug 2025 19:58:59 +0000
Message-ID: <434545.patch.f97b7d9f07e3@nixpkgs.nixlore.dev>
In-Reply-To: <434545@nixpkgs.nixlore.dev>
References: <434545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434545/commits/f97b7d9f07e3d9c67dab1f61e10f0c66b26a19ce
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lelwel/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/le/lelwel/package.nix

diff --git a/pkgs/by-name/le/lelwel/package.nix b/pkgs/by-name/le/lelwel/package.nix
new file mode 100644
index 000000000000..453331006ca3
--- /dev/null
+++ b/pkgs/by-name/le/lelwel/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lelwel";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "0x2a-42";
+    repo = "lelwel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l1817wl0x7mkgHRKxFhoPUUW1gPzfwpvP+4eEjEZrz8=";
+  };
+
+  cargoHash = "sha256-KRQCO7rmqM4mEm+qtTXar2vTcaYiHFI5hekT6Oq/xEE=";
+
+  buildFeatures = [
+    "cli"
+    "lsp"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Resilient LL(1) parser generator for Rust";
+    longDescription = ''
+      Lelwel (Language for Extended LL(1) parsing With Error
+      resilience and Lossless syntax trees) generates recursive
+      descent parsers for Rust using LL(1) grammars with extensions
+      for direct left recursion, operator precedence, semantic
+      predicates, semantic actions, and a restricted ordered choice.
+    '';
+    homepage = "https://github.com/0x2a-42/lelwel";
+    changelog = "https://github.com/0x2a-42/lelwel/releases/tag/v${finalAttrs.version}";
+    mainProgram = "llw";
+    maintainers = with lib.maintainers; [ kpbaks ];
+    license = with lib.licenses; [
+      asl20 # OR
+      mit
+    ];
+  };
+})
