From: "cereal" <cereal.aur@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sprout: init at 0.4.0
Date: Wed, 21 Oct 2026 19:27:09 +0000
Message-ID: <576962.patch.cd53aac67bf5@nixpkgs.nixlore.dev>
In-Reply-To: <576962@nixpkgs.nixlore.dev>
References: <576962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576962/commits/cd53aac67bf5cb0dad3d22acc5353c042d5b1b37
X-GitHub-Login: cerealdevv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sprout/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/sp/sprout/package.nix

diff --git a/pkgs/by-name/sp/sprout/package.nix b/pkgs/by-name/sp/sprout/package.nix
new file mode 100644
index 000000000000..a8a82b4240ab
--- /dev/null
+++ b/pkgs/by-name/sp/sprout/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sprout";
+  version = "0.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "cerealdevv";
+    repo = "sprout";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-thrh9ai1o9hT/QWea8SlxHq+O6Wvl6w8hTRaJHSp6bM=";
+  };
+
+  cargoHash = "sha256-lQKlKei7sREG/4BbpPojqznOMyVKvvZSPivd2mZ+TVU=";
+
+  env.SPROUT_SOURCE = "nix";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SPROUT - System Probing Output diagnostic tool for debugging";
+    homepage = "https://codeberg.org/cerealdevv/sprout";
+    changelog = "https://codeberg.org/cerealdevv/sprout/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "sprout";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cereal ];
+  };
+})
