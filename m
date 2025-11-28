From: "Bin Li" <binli@ubuntu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flowblade: set GDK_BACKEND=x11 and SDL_VIDEODRIVER=x11 as it doesn't support wayland. (#465601)
Date: Fri, 28 Nov 2025 05:12:30 +0000
Message-ID: <465839.patch.255cb9c9b6d1@nixpkgs.nixlore.dev>
In-Reply-To: <465839@nixpkgs.nixlore.dev>
References: <465839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465839/commits/255cb9c9b6d1076c7e4c2a2923f312e7cafb2def
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d10a3b1ea6548af3f111080e13baa7d2951d644a)
---
 pkgs/by-name/fl/flowblade/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flowblade/package.nix b/pkgs/by-name/fl/flowblade/package.nix
index f1feffd63bcc..76971b36db47 100644
--- a/pkgs/by-name/fl/flowblade/package.nix
+++ b/pkgs/by-name/fl/flowblade/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
     makeWrapper $out/flowblade/flowblade $out/bin/flowblade \
       --set FREI0R_PATH ${frei0r}/lib/frei0r-1 \
       --set LADSPA_PATH ${ladspaPlugins}/lib/ladspa \
+      --set GDK_BACKEND x11 \
+      --set SDL_VIDEODRIVER x11 \
       --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
       ''${gappsWrapperArgs[@]}
 
