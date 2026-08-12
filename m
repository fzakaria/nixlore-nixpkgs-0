From: "Felix Albrigtsen" <felix@albrigtsen.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ext4fuse: drop
Date: Wed, 12 Aug 2026 09:14:10 +0000
Message-ID: <551798.patch.8f2e15871811@nixpkgs.nixlore.dev>
In-Reply-To: <551798@nixpkgs.nixlore.dev>
References: <551798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551798/commits/8f2e15871811625bfbae353436b6c0385a8cb53e
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/ext4fuse/package.nix | 45 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ex/ext4fuse/package.nix

diff --git a/pkgs/by-name/ex/ext4fuse/package.nix b/pkgs/by-name/ex/ext4fuse/package.nix
deleted file mode 100644
index 113201fb7f2e..000000000000
--- a/pkgs/by-name/ex/ext4fuse/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fuse,
-  macfuse-stubs,
-  pkg-config,
-  which,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ext4fuse";
-  version = "0.1.3";
-
-  src = fetchFromGitHub {
-    owner = "gerard";
-    repo = "ext4fuse";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-bsFo+aaeNceSme9WBUVg4zpE4DzlmLHv+esQIAlTGGU=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    which
-  ];
-
-  buildInputs = [ (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse) ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 ext4fuse $out/bin/ext4fuse
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "EXT4 implementation for FUSE";
-    mainProgram = "ext4fuse";
-    homepage = "https://github.com/gerard/ext4fuse";
-    maintainers = with lib.maintainers; [ felixalbrigtsen ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2Plus;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24690e20f4af..a3b852ec34b4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -786,6 +786,7 @@ mapAliases {
   evolve-core = throw "'evolve-core' has been removed, as it hindered the removal of flutter329"; # Added 2026-01-25
   eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
   ex_doc = warnAlias "'ex_doc' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.ex_doc' instead." beamPackages.ex_doc; # added 2026-06-15
+  ext4fuse = throw "'ext4fuse' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # added 2026-08-12
   f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
   fabs = throw "'fabs' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   falcon = throw "'falcon' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-16
