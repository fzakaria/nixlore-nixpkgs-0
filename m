From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helixnotes: init at 1.3.6
Date: Mon, 21 Sep 2026 08:39:02 +0000
Message-ID: <565459.patch.b4710854dd24@nixpkgs.nixlore.dev>
In-Reply-To: <565459@nixpkgs.nixlore.dev>
References: <565459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565459/commits/b4710854dd24ca468294fdee3be57bd1486ab67b
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helixnotes/package.nix | 82 ++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/he/helixnotes/package.nix

diff --git a/pkgs/by-name/he/helixnotes/package.nix b/pkgs/by-name/he/helixnotes/package.nix
new file mode 100644
index 000000000000..2231538eeb10
--- /dev/null
+++ b/pkgs/by-name/he/helixnotes/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  fetchPnpmDeps,
+  cargo-tauri,
+  pnpmConfigHook,
+  pnpm,
+  nodejs,
+  pkg-config,
+  jq,
+  moreutils,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  glib-networking,
+  libayatana-appindicator,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "helixnotes";
+  version = "1.3.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "ArkHost";
+    repo = "HelixNotes";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-06U9404JTZju1fjMtzkncWjf2zuww1P+oDLcZak5XkA=";
+  };
+
+  cargoHash = "sha256-t03bO221qKv0EL3h2e12G2qfKfaRW7BMYqTgKcYRYp8=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 4;
+    hash = "sha256-mwM4439o+j8C9XhSHh9QB3nMSVObxmQmbdoTeMs1bVc=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    pnpmConfigHook
+    pnpm
+    nodejs
+    pkg-config
+    jq
+    moreutils
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    glib-networking
+    libayatana-appindicator
+  ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  postPatch = ''
+    # Disable upstream updates.
+    jq '
+      .bundle.createUpdaterArtifacts = false |
+      .plugins.updater = {"active": false, "pubkey": "", "endpoints": []}
+    ' \
+    src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+
+    # Fix the hardcoded library path in libappindicator-sys.
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  '';
+
+  meta = {
+    description = "Clean notes app with rich editing and plain Markdown files on your own disk";
+    homepage = "https://helixnotes.com";
+    downloadPage = "https://gitlab.com/ArkHost/HelixNotes";
+    changelog = "https://gitlab.com/ArkHost/HelixNotes/-/releases/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "helixnotes";
+  };
+})
