From: "whoomee" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosh: add withClient to allow perlless server-only builds
Date: Thu, 25 Dec 2025 11:18:44 +0000
Message-ID: <474070.patch.4a68ad730a11@nixpkgs.nixlore.dev>
In-Reply-To: <474070@nixpkgs.nixlore.dev>
References: <474070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474070/commits/4a68ad730a1130eafe4660b33479fb903b802ca1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mosh/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mosh/package.nix b/pkgs/by-name/mo/mosh/package.nix
index b5b016340d27..362835e86745 100644
--- a/pkgs/by-name/mo/mosh/package.nix
+++ b/pkgs/by-name/mo/mosh/package.nix
@@ -15,6 +15,8 @@
   fetchpatch,
   withUtempter ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl,
   libutempter,
+  # build server binary only when set to false (useful for perlless systems)
+  withClient ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +43,8 @@ stdenv.mkDerivation rec {
     zlib
     openssl
     bash-completion
+  ]
+  ++ lib.optionals withClient [
     perl
   ]
   ++ lib.optional withUtempter libutempter;
@@ -70,9 +74,17 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-completion" ] ++ lib.optional withUtempter "--with-utempter";
 
-  postInstall = ''
-    wrapProgram $out/bin/mosh --prefix PERL5LIB : $PERL5LIB
-  '';
+  postInstall =
+    if withClient then
+      ''
+        wrapProgram $out/bin/mosh --prefix PERL5LIB : $PERL5LIB
+      ''
+    else
+      ''
+        rm $out/bin/mosh
+        rm $out/bin/mosh-client
+        rm -r $out/share/{man,bash-completion}
+      '';
 
   meta = {
     homepage = "https://mosh.org/";
