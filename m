From: "Micha Ober" <git@ober-mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] strichliste: use optimized autoloader
Date: Tue, 02 Jun 2026 15:03:42 +0000
Message-ID: <527170.patch.6cec788e0143@nixpkgs.nixlore.dev>
In-Reply-To: <527170@nixpkgs.nixlore.dev>
References: <527170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527170/commits/6cec788e01436ad90abc2871dfc3d83d4db9e0bb
X-GitHub-Login: m-ober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strichliste/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/strichliste/package.nix b/pkgs/by-name/st/strichliste/package.nix
index ca9221531e91..03ce5c895245 100644
--- a/pkgs/by-name/st/strichliste/package.nix
+++ b/pkgs/by-name/st/strichliste/package.nix
@@ -28,6 +28,10 @@ php.buildComposerProject2 (finalAttrs: {
       --replace-fail "strichliste.yaml" "/etc/strichliste.yaml"
   '';
 
+  postBuild = ''
+    composer dump-autoload --optimize --no-dev --no-scripts --no-interaction --no-cache
+  '';
+
   postInstall = ''
     mkdir $out/bin
     ln -s $out/share/php/strichliste-backend/bin/console $out/bin/strichliste-console
