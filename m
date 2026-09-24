From: "Robert Plant" <rob@robertplant.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paswitch-rs: init at 0.5.0
Date: Thu, 24 Sep 2026 16:12:47 +0000
Message-ID: <566562.patch.e23b0222430b@nixpkgs.nixlore.dev>
In-Reply-To: <566562@nixpkgs.nixlore.dev>
References: <566562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566562/commits/e23b0222430b58f19274f4ae964f22d73057041f
X-GitHub-Login: RobertPlant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swap all PulseAudio output to a sink matched by name or description
instead of by id. https://github.com/RobertPlant/paswitch-rs

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/pa/paswitch-rs/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pa/paswitch-rs/package.nix

diff --git a/pkgs/by-name/pa/paswitch-rs/package.nix b/pkgs/by-name/pa/paswitch-rs/package.nix
new file mode 100644
index 000000000000..b571b196d7f6
--- /dev/null
+++ b/pkgs/by-name/pa/paswitch-rs/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pulseaudio,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "paswitch-rs";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "RobertPlant";
+    repo = "paswitch-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1XTYOky2IHb0queK6Kd2hmCmvLSrLb7Fyq5ljNmr9Hk=";
+  };
+
+  cargoHash = "sha256-xP9mP+KzsGOGyl07RG9pHDYPUeCIBNgZmvZRlYQFWMo=";
+
+  __structuredAttrs = true;
+
+  # pactl is called at runtime; bake in the store path instead of trusting $PATH.
+  postPatch = ''
+    substituteInPlace src/commands.rs \
+      --replace-fail '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
+  '';
+
+  meta = {
+    description = "List and swap to pulse sinks by name";
+    homepage = "https://github.com/RobertPlant/paswitch-rs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ robertplant ];
+    mainProgram = "paswitch-rs";
+    platforms = lib.platforms.linux;
+  };
+})
