From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] HACK: undo changes causing rebuilds
Date: Tue, 30 Sep 2025 16:24:59 +0000
Message-ID: <447520.patch.5554f416e7d5@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/5554f416e7d561eeedacba0de83a37478f4970e9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocom-tool-set/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
index 0be3f3b9dd57..85ed5eebd736 100644
--- a/pkgs/by-name/co/cocom-tool-set/package.nix
+++ b/pkgs/by-name/co/cocom-tool-set/package.nix
@@ -25,7 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   # cocom does $(DESTDIR)/$(libdir) which results in //nix/store/...
   # on cygwin this is interpreted as a network path.
-  installFlags = lib.optionalString stdenv.buildPlatform.isCygwin "DESTDIR=/.";
+  ${if stdenv.buildPlatform.isCygwin then "installFlags" else null} =
+    lib.optionalString stdenv.buildPlatform.isCygwin "DESTDIR=/.";
 
   autoreconfFlags = "REGEX";
 
