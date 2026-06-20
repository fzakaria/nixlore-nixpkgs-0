From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] murale: init at 1.0.0
Date: Sat, 20 Jun 2026 19:10:04 +0000
Message-ID: <533687.patch.a3679c6f55b8@nixpkgs.nixlore.dev>
In-Reply-To: <533687@nixpkgs.nixlore.dev>
References: <533687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533687/commits/a3679c6f55b82b893f0a2db12869719eca18d369
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Username404-59 <w.iron.zombie@gmail.com>
---
 pkgs/by-name/mu/murale/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mu/murale/package.nix

diff --git a/pkgs/by-name/mu/murale/package.nix b/pkgs/by-name/mu/murale/package.nix
new file mode 100644
index 000000000000..5c4633690c3f
--- /dev/null
+++ b/pkgs/by-name/mu/murale/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  mpv,
+  wayland,
+  libxkbcommon,
+  libglvnd,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "murale";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "brenton-keller";
+    repo = "murale";
+    rev = "8461aace00fbda96fbf3e988b314e9dbef1e1a4d"; # There are no tags yet as of writing
+    hash = "sha256-UUHIboFU4aES1zQ2RwuG4dIFSiVpyhy3+WVgbbCEteo=";
+  };
+
+  cargoHash = "sha256-+jlkV+umcbHpPYbwdx0qrzuMkxA7RkSQ2BoYy0xEkck=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    mpv
+    wayland
+    libxkbcommon
+    libglvnd
+  ];
+
+  meta = {
+    description = "Lean, memory-safe video wallpaper player for Wayland compositors ";
+    homepage = "https://github.com/brenton-keller/murale";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "murale";
+    maintainers = with lib.maintainers; [ Username404-59 ];
+  };
+}
