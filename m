From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scarab: ensure bc is in PATH for scaling-settings.bash
Date: Sun, 25 Oct 2026 18:12:25 +0000
Message-ID: <578930.patch.b8371694e7e8@nixpkgs.nixlore.dev>
In-Reply-To: <578930@nixpkgs.nixlore.dev>
References: <578930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578930/commits/b8371694e7e85fba150d06c608978825952610ae
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarab/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index e8e36467b796..37ebce509cf0 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -60,7 +60,9 @@ buildDotnetModule rec {
       install -D omegamaggotprime_''$((i+1))_''${size}x32.png $out/share/icons/hicolor/$size/apps/scarab.png
     done
 
-    wrapProgram "$out/bin/Scarab" --run '. ${./scaling-settings.bash}'
+    wrapProgram "$out/bin/Scarab" \
+      --prefix PATH : "${lib.makeBinPath [ bc ]}" \
+      --run '. ${./scaling-settings.bash}'
   '';
 
   desktopItems = [
