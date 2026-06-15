From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] discord: symlink .app wrapper to $out/bin on Darwin
Date: Mon, 15 Jun 2026 21:15:01 +0000
Message-ID: <532084.patch.b2d320cdb68e@nixpkgs.nixlore.dev>
In-Reply-To: <532084@nixpkgs.nixlore.dev>
References: <532084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532084/commits/b2d320cdb68e82c44dafdfd9e0ea9d7ba1ae7bcc
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/darwin.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
index 92a62fe0ee27..6889e3a5b7f2 100644
--- a/pkgs/applications/networking/instant-messengers/discord/darwin.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
@@ -113,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
       --run '[ -t 1 ] || exec > /dev/null 2>&1' \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
+    mkdir -p $out/bin
+    ln -s "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}"
+
     runHook postInstall
   '';
 
