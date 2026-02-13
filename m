From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpvScripts: remove 'mpv-cheatsheet'
Date: Fri, 13 Feb 2026 23:53:01 +0000
Message-ID: <490264.patch.ed0a5a637c84@nixpkgs.nixlore.dev>
In-Reply-To: <490264@nixpkgs.nixlore.dev>
References: <490264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490264/commits/ed0a5a637c8424fec648c60bf4b6cbbef2df1c20
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unmaintained, and relies on `browserify` which itself is
unmaintained and about to be removed as part of #489959.
---
 pkgs/by-name/mp/mpv/scripts.nix               |  1 +
 .../by-name/mp/mpv/scripts/mpv-cheatsheet.nix | 46 -------------------
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix

diff --git a/pkgs/by-name/mp/mpv/scripts.nix b/pkgs/by-name/mp/mpv/scripts.nix
index 3eb9f39075c7..073b91ca60ec 100644
--- a/pkgs/by-name/mp/mpv/scripts.nix
+++ b/pkgs/by-name/mp/mpv/scripts.nix
@@ -110,6 +110,7 @@ let
       encode
       seekTo
       ; # added 2024-11-28
+    mpv-cheatsheet = throw "'mpv-cheatsheet' is no longer maintained, use 'mpv-cheatsheet-ng' instead"; # added 2026-02-13
     youtube-quality = throw "'youtube-quality' is no longer maintained, use 'quality-menu' instead"; # added 2023-07-14
   };
 in
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
deleted file mode 100644
index 6c148bb84f11..000000000000
--- a/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  nodePackages,
-  stdenvNoCC,
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "mpv-cheatsheet";
-  version = "0.30.0.2";
-
-  src = fetchFromGitHub {
-    owner = "ento";
-    repo = "mpv-cheatsheet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-MWK0CYto3zgn3fivmL43tvgZn6XrjPxKLp0lgTFdplM=";
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  nativeBuildInputs = [ nodePackages.browserify ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    make dist/${finalAttrs.passthru.scriptName}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D dist/${finalAttrs.passthru.scriptName} $out/share/mpv/scripts/${finalAttrs.passthru.scriptName}
-
-    runHook postInstall
-  '';
-
-  passthru.scriptName = "cheatsheet.js";
-
-  meta = {
-    description = "mpv script for looking up keyboard shortcuts";
-    homepage = "https://github.com/ento/mpv-cheatsheet";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ambroisie ];
-  };
-})
