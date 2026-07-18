From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gostringsynth: init at 0-unstable-2022-03-10
Date: Sat, 18 Jul 2026 04:22:55 +0000
Message-ID: <543120.patch.5a9233097ed6@nixpkgs.nixlore.dev>
In-Reply-To: <543120@nixpkgs.nixlore.dev>
References: <543120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543120/commits/5a9233097ed65bf6421dc49e3f1e732d4d18d848
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/go/gostringsynth/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/go/gostringsynth/package.nix

diff --git a/pkgs/by-name/go/gostringsynth/package.nix b/pkgs/by-name/go/gostringsynth/package.nix
new file mode 100644
index 000000000000..195191f42ed6
--- /dev/null
+++ b/pkgs/by-name/go/gostringsynth/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  pkg-config,
+  portaudio,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gostringsynth";
+  version = "0-unstable-2022-03-10";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crnbaker";
+    repo = "gostringsynth";
+    rev = "17a3ff88f78d8d2a5059c96294afb1470a4e09a6";
+    hash = "sha256-YtKUCNPIulmzuEt+9lG8LtJJADCcGGoszXSSSwWFjNI=";
+  };
+
+  vendorHash = "sha256-5PvlF03kWn0gLmh+XfFMBOg8x/oLDPuwa++MVA1+OQs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    portaudio
+  ];
+
+  meta = {
+    description = "Real-time, polyphonic physical-modelling synthesizer that simulates the vibration of strings";
+    homepage = "https://github.com/crnbaker/gostringsynth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "gostringsynth";
+  };
+})
