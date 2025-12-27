From: "Hannes" <github@h-h.win>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-unstable: add bin for cli usage on darwin
Date: Sat, 27 Dec 2025 17:43:33 +0000
Message-ID: <474605.patch.3eb5f4dbbda5@nixpkgs.nixlore.dev>
In-Reply-To: <474605@nixpkgs.nixlore.dev>
References: <474605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474605/commits/3eb5f4dbbda5579d787ee9961c4e14a9f120f7db
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index aaa656e9f1d4..b4e57ca17e3f 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -156,7 +156,8 @@ clangStdenv.mkDerivation rec {
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications
     mv $out/bin/*.app $out/Applications
-    rmdir $out/bin
+    rm $out/bin/* || true
+    ln -s $out/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD $out/bin/openscad-unstable
   '';
 
   nativeCheckInputs = [
