From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/43] serious-sam-classic: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:00 +0000
Message-ID: <579597.patch.ddd4da8222a8@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/ddd4da8222a88df4123ae70b6f3e913b68a48dca
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/se/serious-sam-classic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/serious-sam-classic/package.nix b/pkgs/by-name/se/serious-sam-classic/package.nix
index 12ae5fb92617..d57be7b5a598 100644
--- a/pkgs/by-name/se/serious-sam-classic/package.nix
+++ b/pkgs/by-name/se/serious-sam-classic/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/serioussam --prefix LD_LIBRARY_PATH : ${libvorbis}/lib
     wrapProgram $out/bin/serioussamse --prefix LD_LIBRARY_PATH : ${libvorbis}/lib
+    install -Dm644 ../appimage/serioussam{,se}/*.appdata.xml -t $out/share/metainfo
   '';
 
   meta = {
