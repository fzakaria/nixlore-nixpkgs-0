From: "Gabriel Garnica" <base@gbr.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] helium: linter fixes
Date: Mon, 29 Jun 2026 19:40:18 +0000
Message-ID: <536771.patch.e91a62980eb6@nixpkgs.nixlore.dev>
In-Reply-To: <536771@nixpkgs.nixlore.dev>
References: <536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536771/commits/e91a62980eb65fa923d405b02ddc77e3e19c8c74
X-GitHub-Login: garnicag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
index 3f905424e088..6711cbb9d5f3 100644
--- a/pkgs/by-name/he/helium/package.nix
+++ b/pkgs/by-name/he/helium/package.nix
@@ -18,6 +18,9 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   extraPkgs = pkgs: [ ];
 
   extraInstallCommands = ''
@@ -41,7 +44,7 @@ appimageTools.wrapType2 {
     license = lib.licenses.gpl3Only;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "helium";
-    maintainers = with lib.maintainers; [ jupiterscope ];
+    maintainers = with lib.maintainers; [ jupiterScope ];
     platforms = [ "x86_64-linux" ];
   };
-}
+}
\ No newline at end of file
