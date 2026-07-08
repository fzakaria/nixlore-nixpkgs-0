From: =?utf-8?q?Oliver_J=C3=B5gar?= <me@treier.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ancient: init at 2.3.0
Date: Wed, 08 Jul 2026 20:33:29 +0000
Message-ID: <539709.patch.43dc04bfad5e@nixpkgs.nixlore.dev>
In-Reply-To: <539709@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709/commits/43dc04bfad5e2fa478afd9bf7fa8821415d7302a
X-GitHub-Login: treierxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ancient/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/an/ancient/package.nix

diff --git a/pkgs/by-name/an/ancient/package.nix b/pkgs/by-name/an/ancient/package.nix
new file mode 100644
index 000000000000..e043e433c597
--- /dev/null
+++ b/pkgs/by-name/an/ancient/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  autoconf-archive,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ancient";
+  version = "2.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "temisu";
+    repo = "ancient";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-raRKg4Gm4JFaTGbuBldCOGEAAAQjf92Ud99lyFa/u2w=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    autoconf-archive
+  ];
+
+  meta = {
+    description = "Modern decompressor for old data compression formats";
+    longDescription = ''
+      Collection of decompression routines for old formats
+      popular in the Amiga, Atari, and some other systems from
+      the 80's and 90's, as well as some that are currently
+      used which were used in some specific way in these old systems.
+    '';
+    homepage = "https://github.com/temisu/ancient/";
+    changelog = "https://github.com/temisu/ancient/releases/tag/v${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      bsd2
+      bzip2
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ treierxyz ];
+    mainProgram = "ancient";
+  };
+})
