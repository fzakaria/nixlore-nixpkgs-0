From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustlock: init at 1.1
Date: Sat, 11 Apr 2026 18:44:40 +0000
Message-ID: <509053.patch.3d0b576e7509@nixpkgs.nixlore.dev>
In-Reply-To: <509053@nixpkgs.nixlore.dev>
References: <509053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509053/commits/3d0b576e7509d0b2bff59a6cd6504a3e61c8d297
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustlock/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustlock/package.nix

diff --git a/pkgs/by-name/ru/rustlock/package.nix b/pkgs/by-name/ru/rustlock/package.nix
new file mode 100644
index 000000000000..7fb922b62692
--- /dev/null
+++ b/pkgs/by-name/ru/rustlock/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cairo,
+  pam,
+  gdk-pixbuf,
+  librsvg,
+  pango,
+  libxkbcommon,
+  dbus,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustlock";
+  version = "1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JorySeverijnse";
+    repo = "rustlock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5dsUEErvabk4mx/ABgnKjx7tWQ7Q+f8iXCSt5xf2zOI=";
+  };
+
+  cargoHash = "sha256-x9sYSCiGV7FkJiI3TEq20PTsxTnKZhTAq2l/c8486q4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    cairo
+    pam
+    gdk-pixbuf
+    librsvg
+    pango
+    libxkbcommon
+    dbus
+  ];
+
+  meta = {
+    description = "A high-performance Wayland screen locker written in Rust";
+    homepage = "https://github.com/JorySeverijnse/rustlock";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jory ];
+    mainProgram = "rustlock";
+  };
+})
