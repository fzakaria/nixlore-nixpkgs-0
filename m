From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] rosec-gnome-keyring: init at 0.0.28
Date: Tue, 12 May 2026 17:05:55 +0000
Message-ID: <519494.patch.08392c4798a3@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494/commits/08392c4798a3a1712a0b55ec53d46e3c1743bd4d
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ro/rosec-gnome-keyring/package.nix        | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosec-gnome-keyring/package.nix

diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
new file mode 100644
index 000000000000..7a5d5f39caa8
--- /dev/null
+++ b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  rosec,
+  lld,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: rec {
+  pname = "rosec-gnome-keyring";
+
+  inherit (rosec) src version;
+
+  sourceRoot = "${src.name}/rosec-gnome-keyring";
+
+  cargoHash = "sha256-gkbD1N4veXhETwc5uzL/eq7a6naGq6suqJOAp53suFI=";
+
+  env.RUSTFLAGS = "-C linker=wasm-ld";
+  nativeBuildInputs = [ lld ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "GNOME keyring provider for rosec";
+    homepage = "https://github.com/jmylchreest/rosec";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mikilio ];
+    platforms = lib.platforms.wasi;
+  };
+})
