From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clerk: remove
Date: Mon, 21 Sep 2026 10:38:35 +0000
Message-ID: <565494.patch.171fde8ad0a0@nixpkgs.nixlore.dev>
In-Reply-To: <565494@nixpkgs.nixlore.dev>
References: <565494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565494/commits/171fde8ad0a0a1326bfcc5b04d36c31a6ab79022
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream repository was archived on 2026-05-25 and is now read-only.
---
 pkgs/by-name/cl/clerk/package.nix | 100 ------------------------------
 pkgs/top-level/aliases.nix        |   1 +
 2 files changed, 1 insertion(+), 100 deletions(-)
 delete mode 100644 pkgs/by-name/cl/clerk/package.nix

diff --git a/pkgs/by-name/cl/clerk/package.nix b/pkgs/by-name/cl/clerk/package.nix
deleted file mode 100644
index fac71dda786c..000000000000
--- a/pkgs/by-name/cl/clerk/package.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fzf,
-  installShellFiles,
-  libnotify,
-  makeWrapper,
-  mpc,
-  perlPackages,
-  rofi,
-  stdenv,
-  tmux,
-  unstableGitUpdater,
-  util-linux,
-}:
-
-stdenv.mkDerivation {
-  pname = "clerk";
-  version = "0-unstable-2024-02-20";
-
-  src = fetchFromGitHub {
-    owner = "carnager";
-    repo = "clerk";
-    rev = "a3c4a0b88597e8194a5b29a20bc9eab1a12f4de9";
-    hash = "sha256-UlACMlH4iYj1l/GIpBf6Pb7MuRHWlgxLPgAqzc+Zol8=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  buildInputs = with perlPackages; [
-    perl
-    DataMessagePack
-    DataSectionSimple
-    ConfigSimple
-    TryTiny
-    IPCRun
-    HTTPDate
-    FileSlurper
-    ArrayUtils
-    NetMPD
-  ];
-
-  dontBuild = true;
-
-  strictDeps = true;
-
-  postPatch = ''
-    substituteInPlace clerk_rating_client.service \
-      --replace "/usr" "$out"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mv clerk.pl clerk
-    installBin clerk clerk_rating_client
-    install -D clerk_rating_client.service $out/lib/systemd/user/clerk_rating_client.service
-
-    runHook postInstall
-  '';
-
-  postFixup =
-    let
-      binPath = lib.makeBinPath [
-        fzf
-        libnotify
-        mpc
-        rofi
-        tmux
-        util-linux
-      ];
-    in
-    ''
-      for f in clerk clerk_rating_client; do
-        wrapProgram $out/bin/$f \
-          --prefix PATH : "${binPath}" \
-          --set PERL5LIB $PERL5LIB
-      done
-    '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/carnager/clerk.git";
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    homepage = "https://github.com/carnager/clerk";
-    description = "MPD client based on rofi/fzf";
-    license = lib.licenses.mit;
-    mainProgram = "clerk";
-    maintainers = with lib.maintainers; [
-      anderspapitto
-      wineee
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2a6b9c82a302..62f08f728239 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -569,6 +569,7 @@ mapAliases {
   claude-code-acp = warnAlias "'claude-code-acp' has been renamed to 'claude-agent-acp'" claude-agent-acp; # Added 2026-03-31
   claude-code-bin = warnAlias "'claude-code-bin' has been merged into 'claude-code'" claude-code; # Added 2026-04-18
   clearlyU = clearly-u; # Added 2026-02-08
+  clerk = throw "'clerk' has been removed as the upstream repository has been archived"; # Added 2026-09-21
   cli-visualizer = throw "'cli-visualizer' has been removed as the upstream repository is gone"; # Added 2025-06-05
   cliairplay = throw "'cliairplay' has been removed because Music-Assistant switched fully to airplay-cli"; # Added 2026-07-31
   clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
