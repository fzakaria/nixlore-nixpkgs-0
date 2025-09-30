From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] treewide: undo changes causing rebuilds
Date: Tue, 30 Sep 2025 16:24:09 +0000
Message-ID: <447520.patch.599cbf03c887@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/599cbf03c88716d6cdfd864e8ad403d834c0ab95
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
index 7604b22696d6..90de4bd8b9b0 100644
--- a/pkgs/by-name/gd/gdbm/package.nix
+++ b/pkgs/by-name/gd/gdbm/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ (lib.enableFeature true "libgdbm-compat") ];
 
-  buildFlags = lib.optionalString stdenv.hostPlatform.isCygwin "LDFLAGS=-no-undefined";
+  buildFlags = if stdenv.hostPlatform.isCygwin then "LDFLAGS=-no-undefined" else null;
 
   outputs = [
     "out"
