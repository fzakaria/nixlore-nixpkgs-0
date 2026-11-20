From: "yunfachi" <git@ynf.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nix-secrets-unwrapped: init at 0.6.2
Date: Fri, 20 Nov 2026 23:12:59 +0000
Message-ID: <591061.patch.6090a0966709@nixpkgs.nixlore.dev>
In-Reply-To: <591061@nixpkgs.nixlore.dev>
References: <591061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591061/commits/6090a0966709baedafd3f4680acf56448f56e8a8
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nix-secrets-unwrapped/package.nix      | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-secrets-unwrapped/package.nix

diff --git a/pkgs/by-name/ni/nix-secrets-unwrapped/package.nix b/pkgs/by-name/ni/nix-secrets-unwrapped/package.nix
new file mode 100644
index 000000000000..61ea3c92e181
--- /dev/null
+++ b/pkgs/by-name/ni/nix-secrets-unwrapped/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (self: {
+  pname = "nix-secrets-unwrapped";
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
+    "nix-secrets-cli"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "nix-secrets-cli"
+  ];
+
+  cargoHash = "sha256-CUAdxsPoCOMDPkE9dIodSPVnKndY787P4f+BX7+XLZs=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    exe="$out/bin/${self.meta.mainProgram}"
+
+    installShellCompletion --cmd ${self.meta.mainProgram} \
+      --bash <(COMPLETE=bash $exe) \
+      --fish <(COMPLETE=fish $exe) \
+      --zsh <(COMPLETE=zsh $exe)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Postmodern secrets manager for NixOS";
+    homepage = "https://github.com/unnamed-systems/nix-secrets";
+    license = lib.licenses.eupl12;
+    maintainers = [
+      lib.maintainers.bananad3v
+      lib.maintainers.yunfachi
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "nix-secrets";
+  };
+})
