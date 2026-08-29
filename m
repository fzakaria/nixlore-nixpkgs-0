From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: avoid replacing "awk" in store paths
Date: Sat, 29 Aug 2026 20:06:04 +0000
Message-ID: <557806.patch.c1d634b2923f@nixpkgs.nixlore.dev>
In-Reply-To: <557806@nixpkgs.nixlore.dev>
References: <557806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557806/commits/c1d634b2923f4edd748555d6af6ea9e934a0a569
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We encountered a fish build failure [1] caused by the store path for
gnugrep coincidentally containing the string `awk`. A later substitution
of `awk` replaced this substring with another store path in some files,
resulting in a number of broken paths.

Extending the `awk` pattern to `awk ` solves this problem and should be
relatively safe given that awk requires arguments to be passed.

[1] https://hydra.nixos.org/build/343861659
---
 pkgs/by-name/fi/fish/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 565619aecf2e..3df137dba996 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -254,14 +254,16 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Trailing space in 'awk ' to avoid matching store paths that coincidentally
+    # contain the string 'awk'. (Yes, this has happened before!)
     for cur in share/functions/*.fish; do
       substituteInPlace "$cur" \
         --replace-quiet '/usr/bin/getent' '${lib.getExe getent}' \
-        --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
+        --replace-quiet 'awk ' '${lib.getExe' gawk "awk"} '
     done
     for cur in share/completions/*.fish; do
       substituteInPlace "$cur" \
-        --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
+        --replace-quiet 'awk ' '${lib.getExe' gawk "awk"} '
     done
   ''
   + ''
