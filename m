From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cantus: init at 0.4.0
Date: Sun, 21 Dec 2025 14:15:22 +0000
Message-ID: <472964.patch.84664fb9bbc8@nixpkgs.nixlore.dev>
In-Reply-To: <472964@nixpkgs.nixlore.dev>
References: <472964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472964/commits/84664fb9bbc8e7b2ff13c0f242c89f291f124aad
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cantus/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ca/cantus/package.nix

diff --git a/pkgs/by-name/ca/cantus/package.nix b/pkgs/by-name/ca/cantus/package.nix
new file mode 100644
index 000000000000..2fc13a7ec16d
--- /dev/null
+++ b/pkgs/by-name/ca/cantus/package.nix
@@ -0,0 +1,51 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  pkg-config,
+  autoPatchelfHook,
+  stdenv,
+  wayland,
+  vulkan-loader,
+  libxkbcommon,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "cantus";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "CodedNil";
+    repo = "cantus";
+    tag = version;
+    hash = "sha256-Mox8OGJFbQd3dy/I1O6OjqDa4FAFcZWiS+zOuTwV6js=";
+  };
+
+  cargoHash = "sha256-9+2+PkUA+s6v/Mrpo8M1lLemxClVONbbeHtric2z/Jw=";
+
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchelfHook
+  ];
+
+  runtimeDependencies = [
+    libxkbcommon
+    vulkan-loader
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    wayland
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Beautiful interactive music widget for Wayland";
+    homepage = "https://github.com/CodedNil/cantus";
+    license = lib.licenses.mit;
+    mainProgram = "cantus";
+    maintainers = with lib.maintainers; [ CodedNil ];
+    platforms = lib.platforms.linux;
+  };
+}
