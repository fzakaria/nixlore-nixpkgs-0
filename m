From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-audio: Fix license to MIT AND GPL-2.0-or-later
Date: Sat, 21 Nov 2026 18:15:49 +0000
Message-ID: <591398.patch.6d2892c39297@nixpkgs.nixlore.dev>
In-Reply-To: <591398@nixpkgs.nixlore.dev>
References: <591398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591398/commits/6d2892c39297d93f258c8a196ca0088a32100a78
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream source has both license files, and README.md says:

    Versions up to and including 4.2 are provided under the terms of the
    MIT licence. Code checked in thereafter is licenced under the GNU
    General Public License version 2.

Files headers show "SPDX-License-Identifier: GPL-2.0-or-later".
---
 pkgs/by-name/as/asahi-audio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asahi-audio/package.nix b/pkgs/by-name/as/asahi-audio/package.nix
index d94a91aa6f9d..be095acb4eaf 100644
--- a/pkgs/by-name/as/asahi-audio/package.nix
+++ b/pkgs/by-name/as/asahi-audio/package.nix
@@ -70,7 +70,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/AsahiLinux/asahi-audio";
     changelog = "https://github.com/AsahiLinux/asahi-audio/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      lib.licenses.gpl2Plus
+    ];
     maintainers = with lib.maintainers; [
       flokli
       sempiternal-aurora
