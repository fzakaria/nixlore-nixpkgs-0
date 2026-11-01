From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ersatztv: add bash to wrapper PATH for MPEG-TS scripts
Date: Sun, 01 Nov 2026 02:03:52 +0000
Message-ID: <581614.patch.1147e0468e94@nixpkgs.nixlore.dev>
In-Reply-To: <581614@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614/commits/1147e0468e94da0122f0094e0983fdf029f13956
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ErsatzTV runs its MPEG-TS script for /iptv/channel/{number}.ts with bash,
but bash was not on the wrapper PATH. The NixOS module only puts coreutils,
findutils, gnugrep, gnused and systemd on the service PATH, so the TS endpoint
(and the m3u8 redirect used by channels in TransportStream modes) failed with

  Win32Exception: An error occurred trying to start process 'bash' with
  working directory '/var/lib/private/ersatztv'. No such file or directory

This is not specific to the Next engine; 26.11.3 calls bash the same way.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: pi 1.4.0 (deepseek/deepseek-flash-latest)
---
 pkgs/by-name/er/ersatztv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index d8a24edcff12..2cf9bcf8022b 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -4,6 +4,7 @@
   dotnetCorePackages,
   buildDotnetModule,
   ersatztv-next,
+  bash,
   ffmpeg,
   which,
 }:
@@ -44,6 +45,8 @@ buildDotnetModule rec {
     "PATH"
     ":"
     "${lib.makeBinPath [
+      # ETV runs MPEG-TS scripts (used for /iptv/channel/*.ts) with bash
+      bash
       ffmpeg
       which
     ]}"
