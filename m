From: "utzuro" <utzuro@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rulibre: init at 0.1.2
Date: Sat, 23 May 2026 13:35:29 +0000
Message-ID: <523358.patch.39bd09f8cc7b@nixpkgs.nixlore.dev>
In-Reply-To: <523358@nixpkgs.nixlore.dev>
References: <523358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523358/commits/39bd09f8cc7b4c7e9c340ef7468a3979de34f7b6
X-GitHub-Login: utzuro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rulibre/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ru/rulibre/package.nix

diff --git a/pkgs/by-name/ru/rulibre/package.nix b/pkgs/by-name/ru/rulibre/package.nix
new file mode 100644
index 000000000000..0804f6581b68
--- /dev/null
+++ b/pkgs/by-name/ru/rulibre/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "rulibre";
+  version = "0.1.2";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-os/m2DMJ3+mb1ivs7J9M/O8oFdDNy2SBLHblylBlXKk=";
+  };
+
+  cargoHash = "sha256-EtbTOWywfi4MjJj6Z3DCSlF0HvSw2EU1s6r6v5nXFPE=";
+  cargoDepsName = finalAttrs.pname;
+
+  meta = {
+    description = "A lightweight TUI replacement for Calibre's interface — browse your library and transfer books to your e-reader";
+    homepage = "https://github.com/Glydric/Rulibre";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ utzuro ];
+    mainProgram = "rulibre";
+    platforms = lib.platforms.unix;
+  };
+})
