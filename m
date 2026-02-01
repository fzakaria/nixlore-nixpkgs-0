From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotatui: init at 0.36.2
Date: Sun, 01 Feb 2026 11:22:01 +0000
Message-ID: <485901.patch.9911d2a60139@nixpkgs.nixlore.dev>
In-Reply-To: <485901@nixpkgs.nixlore.dev>
References: <485901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485901/commits/9911d2a60139828cec6b8b88d0300056600792b7
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotatui/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sp/spotatui/package.nix

diff --git a/pkgs/by-name/sp/spotatui/package.nix b/pkgs/by-name/sp/spotatui/package.nix
new file mode 100644
index 000000000000..fcfb1f38127e
--- /dev/null
+++ b/pkgs/by-name/sp/spotatui/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  alsa-lib,
+  openssl,
+  pipewire,
+
+  withPipewireVisualizer ? true,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spotatui";
+  version = "0.36.2";
+
+  src = fetchFromGitHub {
+    owner = "LargeModGames";
+    repo = "spotatui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-E8VIMQUGKWAauN/GTGMOdvHsghhO4E0wVdE9lIk6zEc=";
+  };
+
+  cargoHash = "sha256-nHOLOlAZfp2k0nMAywTJT+TiTkUeybRVu+PkADBY22w=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optional withPipewireVisualizer rustPlatform.bindgenHook;
+
+  buildInputs = [
+    alsa-lib
+    openssl
+  ]
+  ++ lib.optional withPipewireVisualizer pipewire;
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "discord-rpc"
+    "mpris"
+    "streaming"
+    "telemetry"
+  ]
+  ++ lib.optional withPipewireVisualizer "audio-viz";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fully standalone Spotify client for the terminal";
+    homepage = "https://github.com/LargeModGames/spotatui";
+    changelog = "https://github.com/LargeModGames/spotatui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lordmzte ];
+    mainProgram = "spotatui";
+
+    # macOS is supported by upstream, but the package maintainer has no way to test this.
+    platforms = lib.platforms.linux;
+  };
+})
