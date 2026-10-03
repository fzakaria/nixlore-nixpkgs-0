From: "sha1000" <sha1000@local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 03 Oct 2026 11:50:16 +0000
Message-ID: <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770/commits/7d2433b44fed89c330435be25aa65d4faef3a731
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index bde0fe67d742..6f6fedce4cd1 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -62,12 +62,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeBinaryWrapper
     writableTmpDirAsHomeHook
   ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+  ]
   ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
     autoPatchelfHook
     copyDesktopItems
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-    darwin.autoSignDarwinBinariesHook
   ];
 
   buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
@@ -195,10 +195,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://opencode.ai";
     inherit (opencode.meta)
       changelog
+      license
       maintainers
       platforms
       ;
-    license = lib.licenses.mit;
     mainProgram = "opencode-desktop";
   };
 })
