From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilator: fix build on darwin
Date: Thu, 06 Aug 2026 08:44:36 +0000
Message-ID: <549809.patch.2b396535ada1@nixpkgs.nixlore.dev>
In-Reply-To: <549809@nixpkgs.nixlore.dev>
References: <549809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549809/commits/2b396535ada1f3576cdc181afe06ae352a93f5e8
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verilator/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index ccf1decd5fff..8ee26ddd8c33 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -75,8 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     # verilator --gdbbt uses /bin/sh to test if gdb works.
     substituteInPlace bin/verilator --replace-fail "/bin/sh" "${bash}/bin/sh"
   ''
+  # prevent rewriting the lexer signatures to size_t for macOS 26+; upstream flex's FlexLexer.h uses int.
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/flexfix --replace-fail 'platform.system() == "Darwin"' 'False'
+    substituteInPlace src/flexfix \
+      --replace-fail 'if platform.system() == "Darwin":' 'if False:'
   '';
   # grep '^#!/' -R . | grep -v /nix/store | less
   # (in nix-shell after patchPhase)
@@ -106,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       thoughtpolice
+      carlossless
     ];
   };
 })
