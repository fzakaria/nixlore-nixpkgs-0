From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] river-channel: init
Date: Wed, 17 Jun 2026 00:46:37 +0000
Message-ID: <532513.patch.ff9137bfae1e@nixpkgs.nixlore.dev>
In-Reply-To: <532513@nixpkgs.nixlore.dev>
References: <532513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532513/commits/ff9137bfae1eff9226c77443c2d87b2455330946
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 70 +++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ri/river-channel/package.nix

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
new file mode 100644
index 000000000000..6b85d3ed8f90
--- /dev/null
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  fetchpatch,
+  zig,
+  pkg-config,
+  wayland-scanner,
+  wayland-protocols,
+  wayland,
+  river,
+  libxkbcommon,
+  callPackage,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "river-channel";
+  version = "0.4.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Sivecano";
+    repo = "channel";
+    tag = finalAttrs.version;
+    hash = "sha256-sNCdZ486I27nYQOgzQIF1W/Gdfade1Va9ej7RUkt2K8=";
+  };
+
+  patches = [
+    # Doesn't find the xkb header otherwise
+    (fetchpatch {
+      url = "https://codeberg.org/Sivecano/channel/commit/eb36892f7903c91a3584a89df77bd045cb466c71.patch";
+      hash = "sha256-pFucr7lfUillewKGKmcfsDezxdtryJuCeS6COVRMUVw=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    zig
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland-scanner
+    wayland-protocols
+    wayland
+    river
+    libxkbcommon
+  ];
+
+  deps = callPackage ./build.zig.zon.nix { };
+  zigBuildFlags = [
+    "--system"
+    "${finalAttrs.deps}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Input config for river";
+    homepage = "https://codeberg.org/Sivecano/channel";
+    changelog = "https://codeberg.org/Sivecano/channel/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "river-channel";
+    inherit (zig.meta) platforms;
+  };
+})
