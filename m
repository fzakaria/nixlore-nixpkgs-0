From: "yunfachi" <git@ynf.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nix-secrets-activate-unwrapped: init at 0.6.2
Date: Fri, 20 Nov 2026 23:13:01 +0000
Message-ID: <591061.patch.993080207725@nixpkgs.nixlore.dev>
In-Reply-To: <591061@nixpkgs.nixlore.dev>
References: <591061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591061/commits/99308020772585246a9e93fecbbb32d68991b6f5
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-secrets-activate-unwrapped/package.nix

diff --git a/pkgs/by-name/ni/nix-secrets-activate-unwrapped/package.nix b/pkgs/by-name/ni/nix-secrets-activate-unwrapped/package.nix
new file mode 100644
index 000000000000..de6daffde1d5
--- /dev/null
+++ b/pkgs/by-name/ni/nix-secrets-activate-unwrapped/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (self: {
+  pname = "nix-secrets-activate-unwrapped";
+  version = "0.6.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "unnamed-systems";
+    repo = "nix-secrets";
+    tag = "v${self.version}";
+    hash = "sha256-xwQP4fLPmXt67fMc5BaSKgrfsaSbv8tR+Z7kTSn6OqY=";
+  };
+  cargoBuildFlags = [
+    "-p"
+    "nix-secrets-activate"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "nix-secrets-activate"
+  ];
+
+  cargoHash = "sha256-CUAdxsPoCOMDPkE9dIodSPVnKndY787P4f+BX7+XLZs=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Postmodern secrets manager for NixOS, activation stage";
+    homepage = "https://github.com/unnamed-systems/nix-secrets";
+    license = lib.licenses.eupl12;
+    maintainers = [
+      lib.maintainers.bananad3v
+      lib.maintainers.yunfachi
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "nix-secrets-activate";
+  };
+})
