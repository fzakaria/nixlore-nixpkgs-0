From: "Kevin Cotrone" <kevincotrone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clevis: drop redundant systemd-reply-password meson patch
Date: Thu, 19 Feb 2026 00:00:37 +0000
Message-ID: <491919.patch.fdc60ea709ef@nixpkgs.nixlore.dev>
In-Reply-To: <491919@nixpkgs.nixlore.dev>
References: <491919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491919/commits/fdc60ea709ef5a1635642ccaeb9ce1d138d1e925
X-GitHub-Login: cotrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index 944da436ca71..a89337e03f5b 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -78,10 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
   # be vulnerable to code injection. This hint is a courtesy of Stack Exchange:
   # https://unix.stackexchange.com/a/267438
   #
-  # Meson's find_program only searches paths relative to the build prefix
-  # and /usr/lib, neither of which contain systemd-reply-password in the
-  # nix store. Prepend the actual nix store path so meson can find it.
-  #
   # The systemd pkgconfig variable 'systemdsystemunitdir' points into the
   # read-only systemd store path. Redirect unit installation to $out.
   postPatch = ''
@@ -90,10 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace "$f" --replace-fail '/bin/cat' '${lib.getExe' coreutils "cat"}'
     done
 
-    substituteInPlace src/luks/systemd/meson.build \
-      --replace-fail "sd_reply_pass = find_program(" \
-        "sd_reply_pass = find_program('${systemd}/lib/systemd/systemd-reply-password',"
-
     substituteInPlace src/luks/systemd/meson.build \
       --replace-fail "unitdir = systemd.get_pkgconfig_variable('systemdsystemunitdir')" \
         "unitdir = join_paths(get_option('prefix'), 'lib', 'systemd', 'system')"
