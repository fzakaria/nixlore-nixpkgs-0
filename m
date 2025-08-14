From: "Steve Walker" <65963536+stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fzf: don't source automatically
Date: Thu, 14 Aug 2025 12:58:09 +0000
Message-ID: <433661.patch.a6bef88f3ff3@nixpkgs.nixlore.dev>
In-Reply-To: <433661@nixpkgs.nixlore.dev>
References: <433661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433661/commits/a6bef88f3ff366ae5d559545f814fa70db70c41b
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed lines are identical to enabling fish integration in home-manager/nixos thus the options cannot disable it.
---
 pkgs/by-name/fz/fzf/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/fz/fzf/package.nix b/pkgs/by-name/fz/fzf/package.nix
index b0a7337d9e5f..86ae40b25b77 100644
--- a/pkgs/by-name/fz/fzf/package.nix
+++ b/pkgs/by-name/fz/fzf/package.nix
@@ -65,12 +65,6 @@ buildGoModule rec {
 
     # Install shell integrations
     install -D shell/* -t $out/share/fzf/
-    install -D shell/key-bindings.fish $out/share/fish/vendor_functions.d/fzf_key_bindings.fish
-    mkdir -p $out/share/fish/vendor_conf.d
-    cat << EOF > $out/share/fish/vendor_conf.d/load-fzf-key-bindings.fish
-      status is-interactive; or exit 0
-      fzf_key_bindings
-    EOF
 
     cat <<SCRIPT > $out/bin/fzf-share
     #!${runtimeShell}
