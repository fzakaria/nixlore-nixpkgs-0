From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpris-discord-rpc: rename to music-discord-rpc
Date: Sat, 13 Sep 2025 16:46:59 +0000
Message-ID: <442666.patch.68e9cb5c163f@nixpkgs.nixlore.dev>
In-Reply-To: <442666@nixpkgs.nixlore.dev>
References: <442666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442666/commits/68e9cb5c163f0be8b590e38c4b6e83b9995a7d26
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpris-discord-rpc/package.nix | 47 -------------------
 pkgs/by-name/mu/music-discord-rpc/package.nix | 47 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 48 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/mp/mpris-discord-rpc/package.nix
 create mode 100644 pkgs/by-name/mu/music-discord-rpc/package.nix

diff --git a/pkgs/by-name/mp/mpris-discord-rpc/package.nix b/pkgs/by-name/mp/mpris-discord-rpc/package.nix
deleted file mode 100644
index 487038ca16e2..000000000000
--- a/pkgs/by-name/mp/mpris-discord-rpc/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  dbus,
-  openssl,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "mpris-discord-rpc";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "patryk-ku";
-    repo = "mpris-discord-rpc";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-tPIm07q5HWosqhA3zefyuwM+fIztNZe1sSpB/NmUIoE=";
-  };
-
-  cargoHash = "sha256-3MJAvCc0ekUQ+eM5n8MdPNxXJWUgV76vi/Rq7GhhEPE=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    dbus
-    openssl
-  ];
-
-  postInstall = ''
-    mkdir --parents $out/etc/systemd/user
-    substitute $src/mpris-discord-rpc.service $out/etc/systemd/user/mpris-discord-rpc.service \
-      --replace-fail /usr/bin/mpris-discord-rpc $out/bin/mpris-discord-rpc
-  '';
-
-  meta = {
-    description = "Linux Discord rich presence for music, using MPRIS with album cover and progress bar support";
-    homepage = "https://github.com/patryk-ku/mpris-discord-rpc";
-    changelog = "https://github.com/patryk-ku/mpris-discord-rpc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lukaswrz ];
-    mainProgram = "mpris-discord-rpc";
-  };
-})
diff --git a/pkgs/by-name/mu/music-discord-rpc/package.nix b/pkgs/by-name/mu/music-discord-rpc/package.nix
new file mode 100644
index 000000000000..0fd4e53369e1
--- /dev/null
+++ b/pkgs/by-name/mu/music-discord-rpc/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  dbus,
+  openssl,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "music-discord-rpc";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "patryk-ku";
+    repo = "music-discord-rpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tPIm07q5HWosqhA3zefyuwM+fIztNZe1sSpB/NmUIoE=";
+  };
+
+  cargoHash = "sha256-3MJAvCc0ekUQ+eM5n8MdPNxXJWUgV76vi/Rq7GhhEPE=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    openssl
+  ];
+
+  postInstall = ''
+    mkdir --parents $out/etc/systemd/user
+    substitute $src/mpris-discord-rpc.service $out/etc/systemd/user/mpris-discord-rpc.service \
+      --replace-fail /usr/bin/mpris-discord-rpc $out/bin/mpris-discord-rpc
+  '';
+
+  meta = {
+    description = "Cross-platform Discord rich presence for music with album cover and progress bar support";
+    homepage = "https://github.com/patryk-ku/music-discord-rpc";
+    changelog = "https://github.com/patryk-ku/music-discord-rpc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lukaswrz ];
+    mainProgram = "mpris-discord-rpc";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 78a8c4b385be..26792c312054 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1656,6 +1656,7 @@ mapAliases {
   mpdWithFeatures = lib.warnOnInstantiate "mpdWithFeatures has been replaced by mpd.override" mpd.override; # Added 2025-08-08
   mpdevil = plattenalbum; # Added 2024-05-22
   mpg321 = throw "'mpg321' has been removed due to it being unmaintained by upstream. Consider using mpg123 instead."; # Added 2024-05-10
+  mpris-discord-rpc = throw "'mpris-discord-rpc' has been renamed to 'music-discord-rpc'."; # Added 2025-09-14
   mq-cli = throw "'mq-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   mrkd = throw "'mrkd' has been removed as it is unmaintained since 2021"; # Added 2024-12-21
   msp430NewlibCross = msp430Newlib; # Added 2024-09-06
