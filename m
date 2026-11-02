From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-nix-gc: init at 0-unstable-2026-10-08
Date: Mon, 02 Nov 2026 17:14:08 +0000
Message-ID: <582322.patch.28b1487607ef@nixpkgs.nixlore.dev>
In-Reply-To: <582322@nixpkgs.nixlore.dev>
References: <582322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582322/commits/28b1487607effe1df72a4e9cd1beb631c62c6db2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-nix-gc/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/fa/fast-nix-gc/package.nix

diff --git a/pkgs/by-name/fa/fast-nix-gc/package.nix b/pkgs/by-name/fa/fast-nix-gc/package.nix
new file mode 100644
index 000000000000..56de50571d21
--- /dev/null
+++ b/pkgs/by-name/fa/fast-nix-gc/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fast-nix-gc";
+  version = "0-unstable-2026-10-08";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Mic92";
+    repo = "fast-nix-gc";
+    rev = "b4471ec56911541f72f7a7b9b8fee7f42183f21b";
+    hash = "sha256-CNSHu5tKx//E9+ayDlfhk9C/3JVDFxiB0PKYQA37CC4=";
+  };
+
+  cargoHash = "sha256-bHMR29uAAy0lUkqRIxv0GFqCe2ljA/UEsmzVillidkU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A faster nix-collect-garbage";
+    homepage = "https://github.com/Mic92/fast-nix-gc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mic92 ];
+    mainProgram = "fast-nix-gc";
+  };
+})
