From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windterm: move icon to spec-compliant location
Date: Tue, 17 Feb 2026 04:22:21 +0000
Message-ID: <491274.patch.b0a794d975cb@nixpkgs.nixlore.dev>
In-Reply-To: <491274@nixpkgs.nixlore.dev>
References: <491274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491274/commits/b0a794d975cb87ef65d39d9ac974ed7f8a152ae8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
index e99250c70a85..9a9db4d4af50 100644
--- a/pkgs/by-name/wi/windterm/package.nix
+++ b/pkgs/by-name/wi/windterm/package.nix
@@ -73,13 +73,13 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/app $out/share/applications $out/share/pixmaps $out/share/licenses/windterm
+    mkdir -p $out/app $out/share/applications $out/share/licenses/windterm
     cp --recursive --no-preserve=mode . $out/app/windterm
     cat > $out/app/windterm/profiles.config <<EOF
     ${builtins.toJSON profiles}
     EOF
     install -Dm644 $out/app/windterm/license.txt $out/share/licenses/windterm/license.txt
-    install -Dm644 $out/app/windterm/windterm.png $out/share/pixmaps/windterm.png
+    install -Dm644 $out/app/windterm/windterm.png -t $out/share/icons/hicolor/1024x1024/apps
     substituteInPlace $out/app/windterm/windterm.desktop \
       --replace-fail "/usr/bin/" ""
     install -Dm644 $out/app/windterm/windterm.desktop $out/share/applications/windterm.desktop
