From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findutils: move CFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:41:24 +0000
Message-ID: <492205.patch.c4bdbc9f1bbd@nixpkgs.nixlore.dev>
In-Reply-To: <492205@nixpkgs.nixlore.dev>
References: <492205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492205/commits/c4bdbc9f1bbd3557a8afe4e8960df704707286b5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/findutils/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 569877e9c994..7738cbfa020f 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -57,11 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
     "--localstatedir=/var/cache"
   ];
 
-  CFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
-    # TODO: Revisit upstream issue https://savannah.gnu.org/bugs/?59972
-    # https://github.com/Homebrew/homebrew-core/pull/69761#issuecomment-770268478
-    "-D__nonnull\\(params\\)="
-  ];
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    CFLAGS = toString [
+      # TODO: Revisit upstream issue https://savannah.gnu.org/bugs/?59972
+      # https://github.com/Homebrew/homebrew-core/pull/69761#issuecomment-770268478
+      "-D__nonnull\\(params\\)="
+    ];
+  };
 
   postInstall = ''
     moveToOutput bin/locate $locate
