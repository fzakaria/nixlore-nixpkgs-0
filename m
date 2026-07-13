From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] doc/rl-2611: add speechd rewrite release note
Date: Mon, 13 Jul 2026 17:57:39 +0000
Message-ID: <541549.patch.c8f0bd28711b@nixpkgs.nixlore.dev>
In-Reply-To: <541549@nixpkgs.nixlore.dev>
References: <541549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541549/commits/c8f0bd28711b241e6b3d029c37ce923ed5439433
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d9de29b0c06e..f8f517f212e1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -73,6 +73,19 @@
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
 
+- The `services.speechd` module has been rewritten.
+  Output modules (eSpeak NG, Flite, Pico, Festival, MaryTTS, etc.) are now configured through typed, predefined options under `services.speechd.modules.<name>` instead of raw configuration strings.
+  General Speechd settings (e.g. `logLevel`, `logDir`, `defaultVolume`, `symbolsPreproc`, `audioOutputMethod`, `defaultModule`) are now configured through typed options directly under `services.speechd.<name>` instead of a raw `config` string.
+
+
+  The following options have been renamed:
+
+  - `services.speechd.modules` (freeform strings) → `services.speechd.extraModules`
+  - `services.speechd.config` → `services.speechd.extraConfig`
+  - `services.speechd.clients` → `services.speechd.extraClients`
+
+  Backward compatibility is preserved for now: string values assigned to `services.speechd.modules.<name>` are automatically moved to `services.speechd.extraModules.<name>` with a warning. This compatibility shim will be removed in 27.05.
+
 - Rustical migrates from `settings.http.host` and `settings.http.port` to `settings.http.bind` to support UNIX domain sockets as well as TCP sockets in one setting.
 
 - A number of options for `services.llama-cpp` have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
