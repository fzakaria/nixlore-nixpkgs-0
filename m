From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] stardust-xr-non-spatial-input: init at 0.51.1
Date: Sat, 18 Jul 2026 08:41:36 +0000
Message-ID: <543162.patch.5f719ccd39b9@nixpkgs.nixlore.dev>
In-Reply-To: <543162@nixpkgs.nixlore.dev>
References: <543162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543162/commits/5f719ccd39b9053110f4fd40c808d3e8ccecc37f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2036bb1688b2326c81af978ce318441b8722a302)
---
 .../stardust-xr-non-spatial-input/package.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix

diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
new file mode 100644
index 000000000000..3bc4c25c6379
--- /dev/null
+++ b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  libGL,
+  libinput,
+  libxkbcommon,
+  pkg-config,
+  udev,
+  wayland,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxi,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stardust-xr-non-spatial-input";
+  version = "0.51.1";
+
+  src = fetchFromGitHub {
+    owner = "stardustxr";
+    repo = "non-spatial-input";
+    tag = finalAttrs.version;
+    hash = "sha256-CWPEu+WvTtCo2zUXzyQkFcb5bFG9yVu/OnjPuoGKDGA=";
+  };
+
+  cargoHash = "sha256-QZaVDMeuxqHy9iQngb/wpv/P+KxevkoQqGojYIVzo2s=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libGL
+    libinput
+    libxkbcommon
+    udev
+    wayland
+    libx11
+    libxcursor
+    libxrandr
+    libxi
+  ];
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Utilities that allow using non-spatial (e.g. keyboard and mouse) inputs in Stardust";
+    homepage = "https://stardustxr.org";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ stardust-xr ];
+    platforms = lib.platforms.unix;
+  };
+})
