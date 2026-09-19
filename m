From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] direnv: directly delete the fish integration in `installPhase`
Date: Sat, 19 Sep 2026 13:47:59 +0000
Message-ID: <564930.patch.a8aa75e7e845@nixpkgs.nixlore.dev>
In-Reply-To: <564930@nixpkgs.nixlore.dev>
References: <564930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564930/commits/a8aa75e7e845fcdad02692ad271f410cfccbdba6
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direnv/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index c4ad85b195c2..549f7a3f818e 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -48,14 +48,11 @@ buildGoModule (finalAttrs: {
     runHook preInstall
 
     make install PREFIX=$out
+    rm -rf "$out/share/fish"
 
     runHook postInstall
   '';
 
-  postInstall = ''
-    rm -rf "$out/share/fish"
-  '';
-
   nativeCheckInputs = [
     fish
     zsh
