From: "Hitanshu" <121685112+Indra55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bezel: init at 1.0.0
Date: Sat, 10 Oct 2026 19:20:31 +0000
Message-ID: <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
In-Reply-To: <572577@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577/commits/707a850c5391fe52c2d07ae67fda57e6a9b46d01
X-GitHub-Login: Indra55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Indra55/bezel/releases/tag/v1.0.0

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/be/bezel/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/be/bezel/package.nix

diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
new file mode 100644
index 000000000000..9d68a229fb84
--- /dev/null
+++ b/pkgs/by-name/be/bezel/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  udev,
+  runtimeShellPackage,
+  libnotify,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bezel";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Indra55";
+    repo = "bezel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6pItHoEZCJi7Zo89HGzLNqNX+JzM69xBaZbuB3vrPDI=";
+  };
+
+  cargoHash = "sha256-pClznWnPGJyP2j4Pn8M7dwtBgUXrA42GYvT54YSzXWE=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  postPatch = ''
+    substituteInPlace src/dispatcher.rs \
+      --replace-fail '"sh"' '"${lib.getExe' runtimeShellPackage "sh"}"' \
+      --replace-fail '"notify-send"' '"${lib.getExe' libnotify "notify-send"}"'
+  '';
+
+  postInstall = ''
+    install -Dm644 config.toml.example \
+      $out/share/doc/bezel/config.toml.example
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux daemon for configurable trackpad edge gestures";
+    homepage = "https://github.com/Indra55/bezel";
+    changelog = "https://github.com/Indra55/bezel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.Indra55 ];
+    mainProgram = "bezel";
+    platforms = lib.platforms.linux;
+  };
+})
