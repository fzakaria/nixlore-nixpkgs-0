From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gtk3: restore `isocodes` dependency
Date: Fri, 25 Jul 2025 18:59:09 +0000
Message-ID: <428426.patch.cd7cb080fdce@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/cd7cb080fdce9bf8e8162a88d901811a151679e0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homebrew only does this on Linux but I don’t think there’s any
reason for that.
---
 pkgs/development/libraries/gtk/3.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 0b7d1209d653..2fcbd9611180 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -132,9 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       (libepoxy.override { inherit x11Support; })
+      isocodes
     ]
     ++ lib.optionals (x11Support || waylandSupport) [
-      isocodes
       libxkbcommon
     ]
     ++ lib.optionals trackerSupport [
