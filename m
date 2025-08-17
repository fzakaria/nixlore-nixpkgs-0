From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tiled: r-ryantm merge caused package downgrade, 1.11.90 is actually older than 1.11.2
Date: Sun, 17 Aug 2025 02:26:06 +0000
Message-ID: <433541.c3194068544@nixpkgs.nixlore.dev>
In-Reply-To: <433541@nixpkgs.nixlore.dev>
References: <433541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433541#issuecomment-3194068544
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the version number is indeed wired, the author point out that https://github.com/mapeditor/tiled/releases/tag/v1.11.90 is correctly marked as a pre-release. Normally, nix-update should handle the pre-release flag properly. To verify, I checked out the commit from PR #403048 and ran nix-update, which indeed upgraded from 1.11.90 to 1.11.2.

  nix-update logs
```
$ git co c7320fe37790168250d413bddfd0ad6b16b22719
Previous HEAD position was 4c66bec300d8 python3Packages.uv-build: switch homepage to reference docs (#401431)
HEAD is now at c7320fe37790 tiled: 1.11.2 -> 1.11.90

$ nix run .#nix-update -- tiled
$ nix eval --json --impure --expr '
...
Update 1.11.90 -> 1.11.2 in /home/ryan/codes/nixpkgs/pkgs/applications/editors/tiled/default.nix
$ nix-build --expr 'let src = (import "/home/ryan/codes/nixpkgs" (if (builtins.hasAttr "config" (builtins.functionArgs (import "/home/ryan/codes/nixpkgs"))) then { config.checkMeta = false; overlays = []; } else { }))."tiled".src; in (src.overrideAttrs or (f: src // f src)) (_: { outputHash = ""; outputHashAlgo = "sha256"; })' --extra-experimental-features 'flakes nix-command'
Package maintainers:
  - Vladyslav M. (@dywedir)
  - Ryan Yin (@ryan4yin)
$ git -C /home/ryan/codes/nixpkgs diff -- /home/ryan/codes/nixpkgs/pkgs/applications/editors/tiled/default.nix

$ git diff
diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
index 773b149a0b6f..95ff14a96bd5 100644
--- a/pkgs/applications/editors/tiled/default.nix
+++ b/pkgs/applications/editors/tiled/default.nix
@@ -28,13 +28,13 @@ in

 stdenv.mkDerivation rec {
   pname = "tiled";
-  version = "1.11.90";
+  version = "1.11.2";

   src = fetchFromGitHub {
     owner = "mapeditor";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-gGsozdFEE5c315DF+EsIY9wGv50wwrOBycejTkVwEHA=";
+    sha256 = "sha256-9oUKn51MQcsStgIJrp9XW5YAIpAUcO0kzfGnYA3gz/E=";
   };

   nativeBuildInputs = [
```
Since PR #403048 mentioned the update was based on version data from https://repology.org/project/tiled/versions, it appears the issue may originate from Repology's version information.

For reference, Debian's tiled-qt package was updated to version 1.11.90-1 on April 21, 2025, as shown in the [changelog](https://metadata.ftp-master.debian.org/changelogs//main/t/tiled-qt/tiled-qt_1.11.90-1_changelog):

    tiled-qt (1.11.90-1) unstable; urgency=low

      * New upstream release. (Closes: #1081145)

     -- Ying-Chun Liu (PaulLiu) <paulliu@debian.org>  Mon, 21 Apr 2025 06:18:23 +0100
