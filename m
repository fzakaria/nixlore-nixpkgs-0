From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] libz: drop
Date: Fri, 04 Dec 2026 01:08:52 +0000
Message-ID: <597288.patch.bdc383115f18@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/bdc383115f188cb22cc7e84f1543b2ef597402ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7529d716f876eb569975f8af983d18873d8af5ee)
---
 pkgs/by-name/li/libz/package.nix | 44 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/li/libz/package.nix

diff --git a/pkgs/by-name/li/libz/package.nix b/pkgs/by-name/li/libz/package.nix
deleted file mode 100644
index 44c647fd91cd..000000000000
--- a/pkgs/by-name/li/libz/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  gitUpdater,
-  fixDarwinDylibNames,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libz";
-  version = "1.2.8.2025.03.07";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitLab {
-    owner = "sortix";
-    repo = "libz";
-    tag = "libz-${finalAttrs.version}";
-    hash = "sha256-tr9r0X+iHz3LZFgIxi3JMQUnSlyTRtAIhtjwI+DIhpc=";
-  };
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    fixDarwinDylibNames
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-  outputDoc = "dev"; # single tiny man3 page
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "libz-";
-  };
-
-  meta = {
-    homepage = "https://sortix.org/libz/";
-    description = "Clean fork of zlib";
-    license = lib.licenses.zlib;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9e5061cf3771..abe62b33226f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1608,6 +1608,7 @@ mapAliases {
   libXxf86dga = libxxf86dga; # Added 2026-02-06
   libXxf86misc = libxxf86misc; # Added 2026-02-06
   libXxf86vm = libxxf86vm; # Added 2026-02-06
+  libz = warnAlias "'libz' has been replaced by 'zlib', as it was an unmaintained fork. You likely want 'zlib' instead." zlib; # Added 2026-12-03
   light = throw "'light' has been removed because it was unmaintained. 'brightnessctl' and 'acpilight' provide similar functionality."; # Added 2026-02-24
   lightdm-enso-os-greeter = throw "'lightdm-enso-os-greeter' has been removed due to being archived upstream"; # Added 2026-07-19
   lightdm_gtk_greeter = throw "'lightdm_gtk_greeter' has been renamed to/replaced by 'lightdm-gtk-greeter'"; # Converted to throw 2025-10-27
