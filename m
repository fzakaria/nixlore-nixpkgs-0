From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add JorySeverijnse
Date: Thu, 09 Apr 2026 19:32:10 +0000
Message-ID: <508408.patch.73ec23d39cee@nixpkgs.nixlore.dev>
In-Reply-To: <508408@nixpkgs.nixlore.dev>
References: <508408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508408/commits/73ec23d39cee3e7c68ff7d1b3a983e9328b3ddcb
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  6 ++++
 pkgs/by-name/ru/rustlock/package.nix | 50 ++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustlock/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 115c78f08cf3..d3a2e757295d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13113,6 +13113,12 @@
     github = "jorsn";
     githubId = 4646725;
   };
+  JorySeverijnse = {
+    name = "Jory Severijnse";
+    email = "jory@severijnse.eu";
+    github = "JorySeverijnse";
+    githubId = 117462355;
+  };
   joscha = {
     name = "Joscha Loos";
     email = "j.loos@posteo.net";
diff --git a/pkgs/by-name/ru/rustlock/package.nix b/pkgs/by-name/ru/rustlock/package.nix
new file mode 100644
index 000000000000..e3fa04be7a9c
--- /dev/null
+++ b/pkgs/by-name/ru/rustlock/package.nix
@@ -0,0 +1,50 @@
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
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "JorySeverijnse";
+    repo = "rustlock";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-mfQcMCUDncEZ/4qzMna//uzhtrow4axnuTnF88wnvi0=";
+  };
+
+  cargoHash = "sha256-AXWEf4xRARcuOn/rEMhNfNNC6HY/1BZtQSZetX15Eqs=";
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
+  meta = with lib; {
+    description = "A high-performance Wayland screen locker written in Rust";
+    homepage = "https://github.com/JorySeverijnse/rustlock";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    mainProgram = "rustlock";
+  };
+})
