From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readline: move CFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:22:46 +0000
Message-ID: <492200.patch.af2b34f17050@nixpkgs.nixlore.dev>
In-Reply-To: <492200@nixpkgs.nixlore.dev>
References: <492200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492200/commits/af2b34f170504d48e8ff5c78dfe9d174e4af19a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/8.3.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/readline/8.3.nix b/pkgs/development/libraries/readline/8.3.nix
index bc28262304fd..f32bf7c36a59 100644
--- a/pkgs/development/libraries/readline/8.3.nix
+++ b/pkgs/development/libraries/readline/8.3.nix
@@ -83,7 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
   #
   # Method borrowed from
   # https://github.com/msys2/MINGW-packages/commit/35830ab27e5ed35c2a8d486961ab607109f5af50
-  CFLAGS = lib.optionalString stdenv.hostPlatform.isMinGW "-D__USE_MINGW_ALARM -D_POSIX";
+  env = lib.optionalAttrs stdenv.hostPlatform.isMinGW {
+    CFLAGS = toString [
+      "-D__USE_MINGW_ALARM"
+      "-D_POSIX"
+    ];
+  };
 
   # This install error is caused by a very old libtool. We can't autoreconfHook this package,
   # so this is the best we've got!
