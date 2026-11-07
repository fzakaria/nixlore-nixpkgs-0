From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pa_applet: remove
Date: Sat, 07 Nov 2026 16:21:30 +0000
Message-ID: <584559.patch.62085457c191@nixpkgs.nixlore.dev>
In-Reply-To: <584559@nixpkgs.nixlore.dev>
References: <584559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584559/commits/62085457c1911d7fd739d5226a1b33177ae9b602
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream since 2018 (the packaged revision is from 2012), has no maintainers and no dependants in nixpkgs. Keeping it building required ongoing workarounds for newer toolchains.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/pa/pa_applet/package.nix | 61 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pa_applet/package.nix

diff --git a/pkgs/by-name/pa/pa_applet/package.nix b/pkgs/by-name/pa/pa_applet/package.nix
deleted file mode 100644
index 4cbe217f4270..000000000000
--- a/pkgs/by-name/pa/pa_applet/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libpulseaudio,
-  pkg-config,
-  gtk3,
-  glibc,
-  autoconf,
-  automake,
-  libnotify,
-  libx11,
-  xf86-input-evdev,
-}:
-
-stdenv.mkDerivation {
-  pname = "pa-applet";
-  version = "0-unstable-2012-04-11";
-
-  src = fetchFromGitHub {
-    owner = "fernandotcl";
-    repo = "pa-applet";
-    rev = "005f192df9ba6d2e6491f9aac650be42906b135a";
-    sha256 = "sha256-ihvZFXHgr5YeqMKmVY/GB86segUkQ9BYqJYfE3PTgog=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    gtk3
-    libpulseaudio
-    glibc
-    libnotify
-    libx11
-    xf86-input-evdev
-  ];
-
-  preConfigure = ''
-    ./autogen.sh
-  '';
-
-  # work around a problem related to gtk3 updates
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=deprecated-declarations"
-    "-Wno-error=unused-but-set-variable"
-  ];
-
-  postInstall = "";
-
-  meta = {
-    description = "";
-    homepage = "https://github.com/fernandotcl/pa-applet";
-    mainProgram = "pa-applet";
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c497984c83d0..188103c5cde8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2095,6 +2095,7 @@ mapAliases {
   overrideLibcxx = throw "overrideLibcxx has been removed, as it was no longer used and Darwin now uses libc++ from the latest SDK; see the Nixpkgs 25.11 release notes for details"; # Added 2025-09-15
   overrideSDK = throw "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
   owl = throw "'owl' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-24
+  pa_applet = throw "'pa_applet' has been removed, as it has been unmaintained upstream since 2018"; # Added 2026-11-07
   pactorio = throw "'pactorio' has been removed, as it has been unmaintained upstream since February 2024"; # Added 2026-01-01
   pacup = throw "'pacup' has been renamed to/replaced by 'perlPackages.pacup'"; # Converted to throw 2025-10-27
   PageEdit = throw "'PageEdit' has been renamed to/replaced by 'pageedit'"; # Converted to throw 2025-10-27
