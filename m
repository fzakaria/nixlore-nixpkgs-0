From: "Froxwin" <56168224+Froxwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-viewer: init at 0-unstable-2026-07-27
Date: Sun, 23 Aug 2026 18:34:12 +0000
Message-ID: <555818.patch.f4e5d87562d2@nixpkgs.nixlore.dev>
In-Reply-To: <555818@nixpkgs.nixlore.dev>
References: <555818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555818/commits/f4e5d87562d2e0bbd4950dc9083d0a0e5f7cfa34
X-GitHub-Login: Froxwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-viewer/package.nix | 57 +++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-viewer/package.nix

diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
new file mode 100644
index 000000000000..ff3000fd41a8
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  just,
+  cmake,
+  nasm,
+  libcosmicAppHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-viewer";
+  version = "0-unstable-2026-07-27";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-viewer";
+    rev = "6c999eb5100353260d481077f1820ef95ee68ea7";
+    hash = "sha256-KUfWA6ZZMSnzagFJNlHJoWJTcMP2jTd0j7BYTYKfBF4=";
+  };
+
+  cargoHash = "sha256-Ws8ozNY3hwxdkb5g6RuSDyzt3IRk1svm3byXkIpknQE=";
+
+  separateDebugInfo = true;
+  __structuredAttrs = true;
+
+  env.VERGEN_GIT_SHA = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    just
+    cmake
+    nasm
+    libcosmicAppHook
+    rustPlatform.bindgenHook
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "cargo-target-dir"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  meta = {
+    description = "Image viewer for the COSMIC Desktop Environment";
+    homepage = "https://github.com/pop-os/cosmic-viewer";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-viewer";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cosmic ];
+  };
+})
