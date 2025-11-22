From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par-lang: init at 0-unstable-2025-11-20
Date: Sat, 22 Nov 2025 23:31:44 +0000
Message-ID: <464135.patch.9d4537058e73@nixpkgs.nixlore.dev>
In-Reply-To: <464135@nixpkgs.nixlore.dev>
References: <464135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464135/commits/9d4537058e73e88b7b03097ab24e000d95700f75
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par-lang/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/pa/par-lang/package.nix

diff --git a/pkgs/by-name/pa/par-lang/package.nix b/pkgs/by-name/pa/par-lang/package.nix
new file mode 100644
index 000000000000..719a6ebaf921
--- /dev/null
+++ b/pkgs/by-name/pa/par-lang/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  pkg-config,
+  openssl,
+  libGL,
+  libxkbcommon,
+  wayland,
+  xorg,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "par-lang";
+  version = "0-unstable-2025-11-20";
+
+  src = fetchFromGitHub {
+    owner = "faiface";
+    repo = "par-lang";
+    rev = "1f6671068d93defdd14a7ff86b9fc167b6949906";
+    hash = "sha256-skBH5m/cJ7CZJqfDtKxk8AqaP/dwGCmEb9CDtmMUzlU=";
+  };
+
+  cargoHash = "sha256-sW+gAIp/DjlTo44QDXpP6COrCK/CcDlx3no284MEQJo=";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [ openssl ];
+
+  postFixup =
+    let
+      runtimeDependencies = [
+        libGL
+        libxkbcommon
+        wayland
+        xorg.libX11
+        xorg.libXcursor
+        xorg.libXi
+        xorg.libXrandr
+      ];
+    in
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath ${lib.makeLibraryPath runtimeDependencies} $out/bin/par-lang
+    '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    echo 'def Main = Console.Open.print("Hello, World!").close' > test.par
+    diff -U3 --color=auto <($out/bin/par-lang run test.par) <(echo 'Hello, World!')
+
+    runHook postInstallCheck
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "par-playground";
+      desktopName = "Par Playground";
+      genericName = "Experimental concurrent programming language";
+      categories = [ "Development" ];
+      exec = "par-lang playground %f";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Experimental concurrent programming language";
+    homepage = "https://github.com/faiface/par-lang";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "par-lang";
+  };
+}
