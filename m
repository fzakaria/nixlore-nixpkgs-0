From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sis: init at 1.0.1
Date: Thu, 10 Dec 2026 08:54:51 +0000
Message-ID: <600240.patch.33b8ef4a4550@nixpkgs.nixlore.dev>
In-Reply-To: <600240@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240/commits/33b8ef4a4550a94c0e58531e54e550a91727544b
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sis/package.nix | 36 +++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/si/sis/package.nix

diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
new file mode 100644
index 000000000000..713f8bdb9d77
--- /dev/null
+++ b/pkgs/by-name/si/sis/package.nix
@@ -0,0 +1,36 @@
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
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI for systemd units, timers, sockets and the journal";
+    homepage = "https://code.kmein.de/sis";
+    changelog = "https://code.kmein.de/sis/tree/CHANGELOG.md?h=v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      kmein
+      tfc
+    ];
+    mainProgram = "sis";
+    platforms = lib.platforms.linux;
+  };
+})
