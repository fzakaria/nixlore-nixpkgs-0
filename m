From: "Dan Kortschak" <dan@kortschak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backintime-qt: don't bake the build PATH into the wrapper
Date: Sat, 28 Nov 2026 20:55:08 +0000
Message-ID: <594713.patch.ec670f827fcd@nixpkgs.nixlore.dev>
In-Reply-To: <594713@nixpkgs.nixlore.dev>
References: <594713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594713/commits/ec670f827fcd06f28a502fd8655f939d8d132f6a
X-GitHub-Login: kortschak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The three "--prefix PATH" values in preFixup each ended in ":$PATH"
inside double quotes and unescaped. preFixup runs in the builder, so
bash expanded it there and the whole stdenv build PATH was baked into
the wrapper. Mentioning $PATH was redundant anyway, because makeWrapper
--prefix already prepends to the PATH the process inherits at runtime.

https://github.com/NixOS/nixpkgs/issues/594461
---
 pkgs/by-name/ba/backintime-qt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/backintime-qt/package.nix b/pkgs/by-name/ba/backintime-qt/package.nix
index d3336c2183c6..d47db8b6fa4a 100644
--- a/pkgs/by-name/ba/backintime-qt/package.nix
+++ b/pkgs/by-name/ba/backintime-qt/package.nix
@@ -79,8 +79,8 @@ stdenv.mkDerivation {
 
   preFixup = ''
     wrapQtApp "$out/bin/backintime-qt" \
-      --prefix PATH : "${lib.getBin backintime-common}/bin:$PATH" \
-      --prefix PATH : "${diffProgram}:$PATH"
+      --prefix PATH : "${lib.getBin backintime-common}/bin" \
+      --prefix PATH : "${diffProgram}"
 
     substituteInPlace "$out/share/polkit-1/actions/net.launchpad.backintime.policy" \
       --replace-fail "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
       --replace-fail "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
 
     wrapProgram "$out/bin/backintime-qt_polkit" \
-      --prefix PATH : "${lib.getBin polkit}/bin:$PATH"
+      --prefix PATH : "${lib.getBin polkit}/bin"
   '';
 
   meta = {
