From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nixfmt: format cabal2nix output on update script
Date: Thu, 15 Jan 2026 15:34:33 +0000
Message-ID: <480399.patch.2d80158688ce@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/2d80158688ce928a36df5977fe3b5c0fd019d4b9
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9739a232e562a241aba28642e4750203391e7a32)
---
 pkgs/by-name/ni/nixfmt/update.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixfmt/update.sh b/pkgs/by-name/ni/nixfmt/update.sh
index 3a44a0c6279a..f6890b115ef2 100755
--- a/pkgs/by-name/ni/nixfmt/update.sh
+++ b/pkgs/by-name/ni/nixfmt/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p cabal2nix curl jq
+#!nix-shell --pure -i bash -p cabal2nix curl cacert jq nix
 #
 # This script will update the nixfmt derivation to the latest version using
 # cabal2nix.
@@ -24,4 +24,7 @@ cabal2nix --jailbreak \
   "https://github.com/nixos/nixfmt/archive/${release_tag}.tar.gz" \
   >> "$derivation_file"
 
+nix-shell "$script_dir/../../../../" \
+  --run "treefmt --no-cache $derivation_file"
+
 echo "Finished."
