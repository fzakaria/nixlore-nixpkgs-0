From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] tome4: use substituteInPlace instead of sed
Date: Thu, 23 Oct 2025 14:39:31 +0000
Message-ID: <454928.patch.25454ff52fa4@nixpkgs.nixlore.dev>
In-Reply-To: <454928@nixpkgs.nixlore.dev>
References: <454928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454928/commits/25454ff52fa4c9984e3b69dbdaca8b17cd7760da
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tome4/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tome4/package.nix b/pkgs/by-name/to/tome4/package.nix
index 770e5974768b..777ee07186e4 100644
--- a/pkgs/by-name/to/tome4/package.nix
+++ b/pkgs/by-name/to/tome4/package.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = ''
     # http://forums.te4.org/viewtopic.php?f=42&t=49478&view=next#p234354
-    sed -i 's|#include <GL/glext.h>||' src/tgl.h
+    substituteInPlace src/tgl.h \
+      --replace-fail "#include <GL/glext.h>" ""
   '';
 
   nativeBuildInputs = [
