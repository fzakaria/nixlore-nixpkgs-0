From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kwim: init at 0.2.0
Date: Sat, 08 Aug 2026 05:52:18 +0000
Message-ID: <550395.patch.bf042acabc7d@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395/commits/bf042acabc7d16b478c91e4f609706cd2412f2a2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwim/package.nix | 70 ++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/kw/kwim/package.nix

diff --git a/pkgs/by-name/kw/kwim/package.nix b/pkgs/by-name/kw/kwim/package.nix
new file mode 100644
index 000000000000..72387515819f
--- /dev/null
+++ b/pkgs/by-name/kw/kwim/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libxkbcommon,
+  nix-update-script,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  zig_0_16,
+}:
+
+let
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kwim";
+  version = "0.2.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kewuaa";
+    repo = "kwim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ewg259zRCMGq75XXMmPqoFwD5NBEFXXsIj1rvMy31uw=";
+  };
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-rOZZu/Y/rZ7who3hl1qIBHXZtRP7s4FXo0+LNnM6dYo=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+    zig
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    wayland
+    wayland-protocols
+    wayland-scanner
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Input manager for the River Wayland compositor implementing the river-input-management-v1 protocol";
+    homepage = "https://github.com/kewuaa/kwim";
+    changelog = "https://github.com/kewuaa/kwim/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      # Source code
+      gpl3Only
+
+      # Wayland protocols
+      mit
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "kwim";
+    platforms = lib.platforms.linux;
+  };
+})
