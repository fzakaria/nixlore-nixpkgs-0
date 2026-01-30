From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchutils: enable and fix strictDeps
Date: Fri, 30 Jan 2026 19:39:40 +0000
Message-ID: <485444.patch.37c4a333546f@nixpkgs.nixlore.dev>
In-Reply-To: <485444@nixpkgs.nixlore.dev>
References: <485444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485444/commits/37c4a333546f795fa9e82250122348d9a13b7b07
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index cd2882fc3849..da112a427ba3 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
   # tests fail when building in parallel
   enableParallelBuilding = false;
 
+  preConfigure = ''
+    export PERL=${perl.interpreter}
+  '';
+
   postInstall = ''
     for bin in $out/bin/{splitdiff,rediff,editdiff,dehtmldiff}; do
       wrapProgram "$bin" \
@@ -44,6 +48,8 @@ stdenv.mkDerivation rec {
       -exec sed -i '{}' -e 's|/bin/echo|echo|g' \;
   '';
 
+  strictDeps = true;
+
   meta = {
     description = "Tools to manipulate patch files";
     homepage = "http://cyberelk.net/tim/software/patchutils";
