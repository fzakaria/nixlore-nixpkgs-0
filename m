From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linphonePackages.bc-ispell: fix build with glibc 2.44
Date: Mon, 05 Oct 2026 19:05:57 +0000
Message-ID: <570584.patch.4b57c05ae65f@nixpkgs.nixlore.dev>
In-Reply-To: <570584@nixpkgs.nixlore.dev>
References: <570584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570584/commits/4b57c05ae65fb1413761b444c740047a2a69ea40
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ispell's config.h does `#define index strchr`. With glibc 2.44 in C23
mode strchr is a _Generic macro, so glibc's own declaration of index()
expands into it and fails to parse. Build with -std=gnu17, as the
ispell package already does.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../instant-messengers/linphone/bc-ispell/default.nix       | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
index d03f01d4957a..260480c23b5f 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
@@ -44,7 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=incompatible-pointer-types"
+    # Doesn't compile with C23
+    "-std=gnu17"
+  ];
 
   meta = {
     description = "Interactive spelling checker";
