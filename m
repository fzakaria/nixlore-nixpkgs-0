From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findutils: add comments for patch
Date: Thu, 11 Dec 2025 11:46:17 +0000
Message-ID: <469879.patch.e78df918301c@nixpkgs.nixlore.dev>
In-Reply-To: <469879@nixpkgs.nixlore.dev>
References: <469879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469879/commits/e78df918301c5371aeddc6f3ac8b1da4f0a453f9
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add in-tree comments to the patch, to conform with style guide and make
understanding the patch easier.
---
 pkgs/tools/misc/findutils/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index e7d4f5bbd34d..7a54193ca50c 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -24,7 +24,12 @@ stdenv.mkDerivation rec {
     substituteInPlace xargs/xargs.c --replace 'char default_cmd[] = "echo";' 'char default_cmd[] = "${coreutils}/bin/echo";'
   '';
 
-  patches = [ ./no-install-statedir.patch ];
+  patches = [
+    # Skip trying to create install directories:
+    # 1. We already have them
+    # 2. This installer is trying to create /var/cache
+    ./no-install-statedir.patch
+  ];
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
   buildInputs = [ coreutils ]; # bin/updatedb script needs to call sort
