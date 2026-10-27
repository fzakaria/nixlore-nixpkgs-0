From: "Shortwavesurfer2009" <github@feder8.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cuprate: init at 0.1.0-unstable-2026-10-08
Date: Tue, 27 Oct 2026 05:24:31 +0000
Message-ID: <579537.patch.ded11fbaad21@nixpkgs.nixlore.dev>
In-Reply-To: <579537@nixpkgs.nixlore.dev>
References: <579537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579537/commits/ded11fbaad21067d74d6a0cabd8f9d783c08998e
X-GitHub-Login: shortwavesurfer2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI API assistant (openai/gpt-sol-latest)
---
 pkgs/by-name/cu/cuprate/package.nix | 85 +++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuprate/package.nix

diff --git a/pkgs/by-name/cu/cuprate/package.nix b/pkgs/by-name/cu/cuprate/package.nix
new file mode 100644
index 000000000000..5fb102a2e47a
--- /dev/null
+++ b/pkgs/by-name/cu/cuprate/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  patchelf,
+  stdenv,
+}:
+
+let
+  rev = "857af95c043d588e750908f6c6c64d2b13556720";
+in
+rustPlatform.buildRustPackage {
+  pname = "cuprate";
+  version = "0.1.0-unstable-2026-10-08";
+
+  src = fetchFromGitHub {
+    owner = "Cuprate";
+    repo = "cuprate";
+    inherit rev;
+    hash = "sha256-fPJ0OFn6JgXVYpRozVN8kOHLz1aN6bvp+6ByxxxIORg=";
+  };
+
+  # The source archive does not contain Git metadata.
+  GITHUB_SHA = rev;
+
+  cargoHash = "sha256-amPnBlziVSChGr4kt0nry6UpfN/HWbnYYwbPKuKGCUM=";
+
+  nativeBuildInputs = [
+    cmake
+    patchelf
+    pkg-config
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  # RandomX invokes CMake from its Cargo build script.
+  dontUseCmakeConfigure = true;
+
+  cargoBuildFlags = [
+    "--package"
+    "cuprated"
+    "--bin"
+    "cuprated"
+  ];
+
+  # Run cuprated's library unit tests.
+  doCheck = true;
+  cargoTestFlags = [
+    "--package"
+    "cuprated"
+    "--lib"
+  ];
+
+  # RandomX links against the C++ runtime.
+  postFixup = ''
+    patchelf --add-rpath \
+      "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" \
+      "$out/bin/cuprated"
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/cuprated" -h > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Monero node implementation written in Rust";
+    homepage = "https://cuprate.org";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "cuprated";
+    maintainers = [ lib.maintainers.shortwavesurfer2009 ];
+
+    # Initially limit availability to the platform tested so far.
+    platforms = [ "x86_64-linux" ];
+  };
+}
