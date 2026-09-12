From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fast-nix-gc: init at 0.1.0-unstable-2026-09-10
Date: Sat, 12 Sep 2026 18:57:03 +0000
Message-ID: <562665.patch.20ece99cfbf9@nixpkgs.nixlore.dev>
In-Reply-To: <562665@nixpkgs.nixlore.dev>
References: <562665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562665/commits/20ece99cfbf9406e328cbd45819110831bf17a52
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-nix-gc/package.nix | 70 +++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/fa/fast-nix-gc/package.nix

diff --git a/pkgs/by-name/fa/fast-nix-gc/package.nix b/pkgs/by-name/fa/fast-nix-gc/package.nix
new file mode 100644
index 000000000000..e762be71c7f9
--- /dev/null
+++ b/pkgs/by-name/fa/fast-nix-gc/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  sqlite,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fast-nix-gc";
+  version = "0.1.0-unstable-2026-09-10";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Mic92";
+    repo = "fast-nix-gc";
+    rev = "4225a2de3f3b4f1a680d41ad79214b8a973d087b";
+    hash = "sha256-IGiThwVbnJRrWkFXngryoDxa0uPZJnP4fU+dfRWWJxk=";
+  };
+
+  cargoHash = "sha256-bHMR29uAAy0lUkqRIxv0GFqCe2ljA/UEsmzVillidkU=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
+  cargoBuildFlags = [
+    "-p"
+    "fast-nix-gc"
+    "-p"
+    "fast-nix-optimise"
+  ];
+
+  # Each test spawns a GC process with its own rayon pool. Cap the number of
+  # threads so parallel tests do not exhaust the sandbox thread limit.
+  env.RAYON_NUM_THREADS = 2;
+
+  cargoTestFlags = [
+    "-p"
+    "fast-nix-gc"
+    "-p"
+    "fast-nix-common"
+    "-p"
+    "fast-nix-optimise"
+    "-p"
+    "fast-nix-gc-proptest"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/fast-nix-gc --help > /dev/null
+    $out/bin/fast-nix-optimise --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Faster nix-collect-garbage and nix store optimise";
+    homepage = "https://github.com/Mic92/fast-nix-gc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ivan ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "fast-nix-gc";
+  };
+})
