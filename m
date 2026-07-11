From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: sandbox profile no longer required on darwin
Date: Sat, 11 Jul 2026 20:09:16 +0000
Message-ID: <540844.patch.c839a2fcf97b@nixpkgs.nixlore.dev>
In-Reply-To: <540844@nixpkgs.nixlore.dev>
References: <540844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540844/commits/c839a2fcf97b5815f3111805fbd567f627ce999c
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unclear what the upstream change was, but my local build no longer fails
with the special sandbox profile removed. Removing this will be a
convenience for sandboxed darwin users who will no longer have to specify
`--option sandbox relaxed` to build the package.
---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 924f515fff27..c89aa3c3feda 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -247,10 +247,6 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
-  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    (allow mach-lookup (global-name "com.apple.coreservices.launchservicesd"))
-  '';
-
   postInstall = ''
     # Use a standard font
     mkdir -p $out/share/mpv
