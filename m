From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] rosec-bitwarden-sm: init at 0.0.28
Date: Tue, 12 May 2026 17:05:54 +0000
Message-ID: <519494.patch.ad500a8f37d1@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494/commits/ad500a8f37d1cc082e26de5163bf71b4049f0f4b
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ro/rosec-bitwarden-sm/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosec-bitwarden-sm/package.nix

diff --git a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
new file mode 100644
index 000000000000..c30a64efea13
--- /dev/null
+++ b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  rosec,
+  lld,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: rec {
+  pname = "rosec-bitwarden-sm";
+
+  inherit (rosec) src version;
+
+  sourceRoot = "${src.name}/rosec-bitwarden-sm";
+
+  cargoHash = "sha256-E4xxxK+7LEyYh7QtLnN8bHYwb2I9DQ7t4Inxbu72Fq4=";
+
+  env.RUSTFLAGS = "-C linker=wasm-ld";
+  nativeBuildInputs = [ lld ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Bitwarden Secret Manager provider for rosec";
+    homepage = "https://github.com/jmylchreest/rosec";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mikilio ];
+    platforms = lib.platforms.wasi;
+  };
+})
