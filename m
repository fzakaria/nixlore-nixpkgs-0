From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] river-channel: init at 0.4.1
Date: Tue, 15 Sep 2026 22:24:36 +0000
Message-ID: <563730.patch.e9663c4d512d@nixpkgs.nixlore.dev>
In-Reply-To: <563730@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730/commits/e9663c4d512d2337e6f7c575be4b02c96c257da9
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 65 +++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ri/river-channel/package.nix

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
new file mode 100644
index 000000000000..5f162c689b8c
--- /dev/null
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  zig,
+  pkg-config,
+  wayland-scanner,
+  wayland-protocols,
+  wayland,
+  river,
+  libxkbcommon,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "river-channel";
+  version = "0.4.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Sivecano";
+    repo = "channel";
+    tag = finalAttrs.version;
+    hash = "sha256-AIP5SO7p2Z8fYeLSoIliSya2fQALV1xkkYfIRdHY6TQ=";
+  };
+
+  nativeBuildInputs = [
+    zig
+    pkg-config
+  ];
+
+  buildInputs = [
+    # wayland-scanner must be placed in buildInputs in order for build to succeed
+    wayland-scanner
+    wayland-protocols
+    wayland
+    river
+    libxkbcommon
+  ];
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-RD/0GMhzh26P2Hxb/5ksLC4kvLNOG489ojbFwwscIr8=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} $ZIG_GLOBAL_CACHE_DIR/p
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Input config for river";
+    homepage = "https://codeberg.org/Sivecano/channel";
+    changelog = "https://codeberg.org/Sivecano/channel/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+      atemu
+    ];
+    mainProgram = "channel";
+  };
+})
