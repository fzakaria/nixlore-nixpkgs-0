From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains: fix linux builder script for 2026.2 IDEs
Date: Sat, 25 Jul 2026 21:12:06 +0000
Message-ID: <545759.patch.d38e056c5282@nixpkgs.nixlore.dev>
In-Reply-To: <545759@nixpkgs.nixlore.dev>
References: <545759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545759/commits/d38e056c5282c4b6d0709360197ed5656883b2ff
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/builder/linux.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index a95b82f38f05..edaf0959e1fe 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -86,6 +86,8 @@ lib.extendMkDerivation {
         fontconfig
         libGL
         libx11
+        # required for the bundled jcef-plugin
+        udev
       ];
 
       nativeBuildInputs = nativeBuildInputs ++ [
@@ -186,6 +188,10 @@ lib.extendMkDerivation {
         runHook postInstall
       '';
 
+      preFixup = ''
+        addAutoPatchelfSearchPath "${jdk.home}/lib"
+      '';
+
       preferLocalBuild = !(finalAttrs.meta.license.free or true);
 
       meta = meta // {
