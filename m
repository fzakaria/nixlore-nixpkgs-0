From: "Alexander Ratajczak" <a4blue@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stash: fix issue in configurePhase in which the go modcache could not create an index dir
Date: Tue, 10 Nov 2026 21:34:45 +0000
Message-ID: <586418.patch.d90390cc12fa@nixpkgs.nixlore.dev>
In-Reply-To: <586418@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418/commits/d90390cc12fa5b185cfd3cd69b65eeec0f8c7b63
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index 830eecd51518..5829d45957ce 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   lib,
+  writableTmpDirAsHomeHook,
   nixosTests,
   nodejs,
   pnpm_10,
@@ -42,6 +43,9 @@ buildGo126Module (finalAttrs: {
 
   subPackages = [ "cmd/stash" ];
 
+  # This should fix the error Message "failed to create modcache index dir: mkdir /homeless-shelter: permission denied"
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
   postConfigure = ''
     cp -a ${finalAttrs.passthru.frontend} ui/v2.5/build
     # `go mod tidy` requires internet access and does nothing
