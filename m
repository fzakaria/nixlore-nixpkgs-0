From: "Egor Konovalov" <egor.konovalov@vmssoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] anki: evaluate gappsWrapperArgs preFixup on Linux only
Date: Mon, 19 Jan 2026 08:37:52 +0000
Message-ID: <481574.patch.195698b45cfd@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574/commits/195698b45cfdbbefb8ec3b9afbc220250252fb69
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 6e8329aaeda0..47320e73468a 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -287,7 +287,7 @@ python3Packages.buildPythonApplication rec {
 
   preFixup = ''
     makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''"''${gappsWrapperArgs[@]}"''}
       "''${qtWrapperArgs[@]}"
       --prefix PATH ':' "${lame}/bin:${mpv-unwrapped}/bin"
       --prefix PYTHONPATH ':' "$lib/${python3.sitePackages}"
