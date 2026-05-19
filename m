From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tfenv: fix darwin writable config dir
Date: Tue, 19 May 2026 09:10:52 +0000
Message-ID: <521878.patch.02f97fba6357@nixpkgs.nixlore.dev>
In-Reply-To: <521878@nixpkgs.nixlore.dev>
References: <521878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878/commits/02f97fba635767bc15d745bf218cd498481026cc
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfenv/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
index bc21572b82cf..98c4b18c71b6 100644
--- a/pkgs/by-name/tf/tfenv/package.nix
+++ b/pkgs/by-name/tf/tfenv/package.nix
@@ -61,7 +61,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     for f in $out/share/tfenv/bin/* $out/share/tfenv/libexec/*; do
       [ -f "$f" ] || continue
       wrapProgram "$f" \
-        --prefix PATH : "${runtimePath}:$out/share/tfenv/bin-extra"
+        --prefix PATH : "${runtimePath}:$out/share/tfenv/bin-extra" \
+        --run 'export TFENV_CONFIG_DIR=''${TFENV_CONFIG_DIR:-''${XDG_DATA_HOME:-''$HOME/.local/share}/tfenv}'
     done
 
     ln -s $out/share/tfenv/bin/tfenv $out/bin/tfenv
