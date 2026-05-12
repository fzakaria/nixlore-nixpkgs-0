From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] rosec-bitwarden-pm: init at 0.0.28
Date: Tue, 12 May 2026 17:05:53 +0000
Message-ID: <519494.patch.b13a2fd7bc88@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494/commits/b13a2fd7bc886dfc13257e02c4b247bf54cbcf2f
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ro/rosec-bitwarden-pm/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosec-bitwarden-pm/package.nix

diff --git a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
new file mode 100644
index 000000000000..a9431c519d73
--- /dev/null
+++ b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  rosec,
+  lld,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: rec {
+  pname = "rosec-bitwarden-pm";
+
+  inherit (rosec) src version;
+
+  sourceRoot = "${src.name}/rosec-bitwarden-pm";
+
+  cargoHash = "sha256-hNeCZPclwz2WMKnHsECBL0TduqkWsYhadEfsw54lGBg=";
+
+  env.RUSTFLAGS = "-C linker=wasm-ld";
+  nativeBuildInputs = [ lld ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Bitwarden (Personal) provider for rosec";
+    homepage = "https://github.com/jmylchreest/rosec";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mikilio ];
+    platforms = lib.platforms.wasi;
+  };
+})
