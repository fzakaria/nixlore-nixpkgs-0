From: "MartiniMoe" <martini.moe@cheex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sointu: init at 0.4.1-unstable-2025-08-13
Date: Wed, 13 Aug 2025 22:05:18 +0000
Message-ID: <433507.patch.b976804e14c6@nixpkgs.nixlore.dev>
In-Reply-To: <433507@nixpkgs.nixlore.dev>
References: <433507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433507/commits/b976804e14c6020ea68c3bf2bac609b98963ada6
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a package that installs sointu-track, sointu-compile and
sointu-play.
---
 pkgs/by-name/so/sointu/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/so/sointu/package.nix

diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
new file mode 100644
index 000000000000..cf4a2cdf190f
--- /dev/null
+++ b/pkgs/by-name/so/sointu/package.nix
@@ -0,0 +1,59 @@
+{
+  buildGo123Module,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  nix-update-script,
+  alsa-lib,
+  libGL,
+  libxkbcommon,
+  vulkan-headers,
+  wayland,
+  xorg,
+}:
+
+buildGo123Module {
+  pname = "sointu";
+  version = "0.4.1-unstable-2025-08-13";
+
+  src = fetchFromGitHub {
+    owner = "vsariola";
+    repo = "sointu";
+    rev = "74fea4138fd788eddeb726440c872937de56fd1c";
+    hash = "sha256-kHK35Bt/+ucPCsFE3p72J3jSHzhOK9QKtJPG+3grBvs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libGL
+    libxkbcommon
+    vulkan-headers
+    wayland
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXfixes
+  ];
+
+  proxyVendor = true;
+  vendorHash = "sha256-gLDLKqu6k7/nwv6xHUE6MIYrbQFfVFAuUiMbLptcE5k=";
+
+  subPackages = [
+    "cmd/sointu-track"
+    "cmd/sointu-compile"
+    "cmd/sointu-play"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fork of 4klang that can target 386, amd64 and WebAssembly";
+    mainProgram = "sointu-track";
+    homepage = "https://github.com/vsariola/sointu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ martinimoe ];
+  };
+}
