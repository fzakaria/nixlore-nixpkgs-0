From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shmooz: init at 0.3.0
Date: Mon, 24 Aug 2026 12:47:49 +0000
Message-ID: <556058.patch.eced3ac6f7a4@nixpkgs.nixlore.dev>
In-Reply-To: <556058@nixpkgs.nixlore.dev>
References: <556058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556058/commits/eced3ac6f7a4dabf22c0813304fe9a3c944f09c7
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shmooz/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sh/shmooz/package.nix

diff --git a/pkgs/by-name/sh/shmooz/package.nix b/pkgs/by-name/sh/shmooz/package.nix
new file mode 100644
index 000000000000..5c99331b637b
--- /dev/null
+++ b/pkgs/by-name/sh/shmooz/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libxkbcommon,
+  stdenv,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shmooz";
+  version = "0.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "chmouel";
+    repo = "shmooz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U7nF2P1RRmDWk2C0DyXzGh+7TUk0kF3kVXGiKyFLCPA=";
+  };
+
+  cargoHash = "sha256-EKrrv89MclJKaX0pVnpmUzMIso3pXyJt4IBJN1muRz0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libxkbcommon
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A zoom / magnifier / screenshot /color picker utility for Wayland compositors written in Rust";
+    homepage = "https://github.com/chmouel/shmooz";
+    changelog = "https://github.com/chmouel/shmooz/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.lnk3 ];
+    mainProgram = "shmooz";
+  };
+})
