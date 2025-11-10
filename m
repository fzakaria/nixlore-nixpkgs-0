From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alacritty-theme: remove executable bit from theme files
Date: Mon, 10 Nov 2025 20:19:40 +0000
Message-ID: <460462.patch.8363cb4dc34f@nixpkgs.nixlore.dev>
In-Reply-To: <460462@nixpkgs.nixlore.dev>
References: <460462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460462/commits/8363cb4dc34f4a86219ff9199acc6561b1e69fc4
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index fead8a940baa..11e3d0e732d7 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    install -Dt $out/share/alacritty-theme themes/*.toml
+    install -Dm644 -t $out/share/alacritty-theme themes/*.toml
     runHook postInstall
   '';
 
