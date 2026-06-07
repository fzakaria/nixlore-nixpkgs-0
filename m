From: "Alister MacCormack" <78695941+a-maccormack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mmterm: init at 0.5.0
Date: Sun, 07 Jun 2026 16:51:56 +0000
Message-ID: <529197.patch.083a72dfcbee@nixpkgs.nixlore.dev>
In-Reply-To: <529197@nixpkgs.nixlore.dev>
References: <529197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529197/commits/083a72dfcbeebfa9e7daab7bc509182bbbb8c23e
X-GitHub-Login: a-maccormack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmterm/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/mm/mmterm/package.nix

diff --git a/pkgs/by-name/mm/mmterm/package.nix b/pkgs/by-name/mm/mmterm/package.nix
new file mode 100644
index 000000000000..5292a77c480b
--- /dev/null
+++ b/pkgs/by-name/mm/mmterm/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  freetype,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mmterm";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "roramirez";
+    repo = "mmterm";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-EKrEKaIA9uAarPJECdR9aqWDBJ2c2l/K+vEZuIVT89o=";
+  };
+
+  cargoHash = "sha256-tkQLxgVjcCX/NfJdyb1XLkzHbNgc3km0YxqiWiB0jkQ=";
+
+  doCheck = false;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    wayland
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform terminal emulator with modal input (vim-style), PTY backend, and split-pane support";
+    homepage = "https://github.com/roramirez/mmterm";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ a-maccormack ];
+    mainProgram = "mmterm";
+    platforms = lib.platforms.linux;
+  };
+})
