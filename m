From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] horizon-server: init at nightly 2026-12-07
Date: Fri, 30 Oct 2026 14:44:42 +0000
Message-ID: <580999.patch.1fb3ac7432ac@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999/commits/1fb3ac7432ac02aa5c294d04c95fd7ff8ac16466
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/horizon-server/package.nix | 94 ++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/ho/horizon-server/package.nix

diff --git a/pkgs/by-name/ho/horizon-server/package.nix b/pkgs/by-name/ho/horizon-server/package.nix
new file mode 100644
index 000000000000..82b15d10e22d
--- /dev/null
+++ b/pkgs/by-name/ho/horizon-server/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  rustc,
+  fetchFromGitLab,
+  pkg-config,
+  makeWrapper,
+  jdk25,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "horizon-server";
+  version = "0-unstable-2026-12-07";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "horizon-rust";
+    repo = "horizon";
+    rev = "7e4d9123768a7ed76cd2849fa4a82be61279be83";
+    hash = "sha256-kUShvZKBcW0YuHZzjXoEEnzJ1QLpQYOieNJOjPqZiY4=";
+  };
+
+  cargoHash = "sha256-t+z11txQ/9+MRZMWw1iaCzOXF0kDXnEUwBoq6snSUl0=";
+
+  cargoBuildFlags = [
+    "--package=horizon-server"
+    "--package=horizon-prepare"
+  ];
+
+  # horizon-engine is horizon-client without audio/controllers (docs/server.md).
+  buildNoDefaultFeatures = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  # Parity harnesses need a prepared vanilla tree; not available in the Nix sandbox.
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    cargoOut="target/${stdenv.hostPlatform.rust.cargoShortTarget}/release"
+
+    mkdir -p $out/lib/horizon-server $out/bin
+    install -Dm755 $cargoOut/horizon-server $out/lib/horizon-server/horizon-server
+    install -Dm755 $cargoOut/horizon-prepare $out/lib/horizon-server/horizon-prepare
+    install -Dm644 research-lock.json $out/lib/horizon-server/
+    cp -r mods $out/lib/horizon-server/
+
+    for prog in horizon-server horizon-prepare; do
+      makeWrapper $out/lib/horizon-server/$prog $out/bin/$prog \
+        --prefix PATH : ${lib.makeBinPath [ jdk25 ]}
+    done
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/horizon-server --version
+    $out/bin/horizon-prepare --version
+    runHook postInstallCheck
+  '';
+
+  passthru.upstreamTag = "nightly";
+
+  meta = {
+    description = "Dedicated server for Horizon, an unofficial native Minecraft: Java Edition 26.3 implementation";
+    longDescription = ''
+      Hosts a Minecraft Java Edition 26.3 compatible server using Horizon's
+      native engine. Game files must be prepared from your own legally obtained
+      copy of Minecraft with horizon-prepare before the server can run.
+
+      Not an official Minecraft product. Not approved by or associated with
+      Mojang or Microsoft. Horizon contains no Minecraft code, assets or data.
+    '';
+    homepage = "https://playhorizon.dev";
+    changelog = "https://github.com/horizon-rust/horizon/releases/tag/${finalAttrs.passthru.upstreamTag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cleboost ];
+    mainProgram = "horizon-server";
+    platforms = rustc.meta.platforms;
+  };
+})
