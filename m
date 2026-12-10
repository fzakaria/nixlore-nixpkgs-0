From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sis: init at 1.0.1
Date: Thu, 10 Dec 2026 08:54:51 +0000
Message-ID: <600240.patch.560c625195aa@nixpkgs.nixlore.dev>
In-Reply-To: <600240@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240/commits/560c625195aadc0cb8761ba1d7bf416de1fa699b
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sis/package.nix | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/si/sis/package.nix

diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
new file mode 100644
index 000000000000..06db4d48eb88
--- /dev/null
+++ b/pkgs/by-name/si/sis/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sis";
+  version = "1.0.1";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-g8GKVXiYoTp7RUO54U20JloqbvSsCrBQmeYzBVeUqug=";
+  };
+
+  cargoHash = "sha256-zDLg9aEWn35ux9GZz9dSKQEjK/mvCfDEKjrL1LqCWng=";
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI for systemd units, timers, sockets and the journal";
+    homepage = "https://code.kmein.de/sis";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      kmein
+      tfc
+    ];
+    mainProgram = "sis";
+    platforms = lib.platforms.linux;
+  };
+})
