From: "HenrijsS" <henrijs.sprogis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix code-next icon.
Date: Thu, 23 Apr 2026 15:33:09 +0000
Message-ID: <512815.patch.d6b039ef67c3@nixpkgs.nixlore.dev>
In-Reply-To: <512815@nixpkgs.nixlore.dev>
References: <512815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512815/commits/d6b039ef67c38806ec9783006189d43f75329028
X-GitHub-Login: HenrijsS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsurf-next/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/windsurf-next/package.nix b/pkgs/by-name/wi/windsurf-next/package.nix
index e452d8b27481..d5eab77f4721 100644
--- a/pkgs/by-name/wi/windsurf-next/package.nix
+++ b/pkgs/by-name/wi/windsurf-next/package.nix
@@ -12,7 +12,7 @@ let
     (lib.importJSON ./info.json)."${stdenv.hostPlatform.system}"
       or (throw "windsurf-next: unsupported system ${stdenv.hostPlatform.system}");
 in
-buildVscode {
+(buildVscode {
   inherit commandLineArgs useVSCodeRipgrep;
 
   inherit (info) version vscodeVersion;
@@ -57,4 +57,10 @@ buildVscode {
     ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
-}
+}).overrideAttrs (oldAttrs: {
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Windsurf Next uses code-next.png instead of code.png
+    cp $out/lib/windsurf-next/resources/app/resources/linux/code-next.png \
+       $out/lib/windsurf-next/resources/app/resources/linux/code.png
+  '' + oldAttrs.postInstall or "";
+})
