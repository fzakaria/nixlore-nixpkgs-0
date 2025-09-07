From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-fcitx5: fix sed command
Date: Sun, 07 Sep 2025 16:33:54 +0000
Message-ID: <440987.patch.3c1c017c51ec@nixpkgs.nixlore.dev>
In-Reply-To: <440987@nixpkgs.nixlore.dev>
References: <440987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440987/commits/3c1c017c51ec03046f95f035f3e41e224d479f08
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-fcitx5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
index bc719eb21095..93b0e4e660bd 100644
--- a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
+++ b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
   ''
   + lib.optionalString withRoundedCorners ''
-    find src -name theme.conf -exec sed -iE 's/^# (Image=(panel|highlight).svg)/\1/' {} +
+    find src -name theme.conf -exec sed -i -E 's/^# (Image=(panel|highlight).svg)/\1/' {} +
   ''
   + ''
     mkdir -p $out/share/fcitx5
