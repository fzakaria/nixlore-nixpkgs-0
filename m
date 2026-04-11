From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zinit: use $man and normalize install permissions
Date: Sat, 11 Apr 2026 00:16:24 +0000
Message-ID: <508798.patch.40b3b096a9d3@nixpkgs.nixlore.dev>
In-Reply-To: <508798@nixpkgs.nixlore.dev>
References: <508798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508798/commits/40b3b096a9d35effce234a530d2eff9ed0077f3d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zinit/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
index bd9ec48a7553..64e73f9cf6ba 100644
--- a/pkgs/by-name/zi/zinit/package.nix
+++ b/pkgs/by-name/zi/zinit/package.nix
@@ -34,20 +34,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     # Source files
     mkdir -p $out/share/zinit
-    install -m0644 zinit{,-side,-install,-autoload,-additional}.zsh _zinit $out/share/zinit
-    install -m0755 share/git-process-output.zsh $out/share/zinit
-    install -m0644 share/rpm2cpio.zsh $out/share/zinit
+    install -m0444 zinit{,-side,-install,-autoload,-additional}.zsh _zinit $out/share/zinit
+    install -m0555 share/git-process-output.zsh $out/share/zinit
+    install -m0444 share/rpm2cpio.zsh $out/share/zinit
 
     # Autocompletion
     installShellCompletion --zsh _zinit
 
     # Manpage
-    mkdir -p ${placeholder "man"}/share/man/man{1..9}
+    # otherwsise zinit tries to create them in the nix store
+    mkdir -p $man/share/man/man{1..9}
     installManPage doc/zinit.1
 
     mkdir -p $doc/share/doc/zinit
-    install -m0644 doc/zsdoc/*.adoc $doc/share/doc/zinit
-    install -m0644 doc/HACKING.md $doc/share/doc/zinit
+    install -m0444 doc/zsdoc/*.adoc $doc/share/doc/zinit
+    install -m0444 doc/HACKING.md $doc/share/doc/zinit
 
     runHook postInstall
   '';
@@ -55,8 +56,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   postFixup = ''
     substituteInPlace $out/share/zinit/zinit.zsh \
       --replace-fail zinit.1 zinit.1.gz \
-      --replace-fail "\''${ZINIT[BIN_DIR]}/doc" ${placeholder "man"}/share/man/man1 \
-      --replace-fail "ZINIT[MAN_DIR]:=\''${ZPFX}/man" "ZINIT[MAN_DIR]:=${placeholder "man"}/share/man"
+      --replace-fail "\''${ZINIT[BIN_DIR]}/doc" $man/share/man/man1 \
+      --replace-fail "ZINIT[MAN_DIR]:=\''${ZPFX}/man" "ZINIT[MAN_DIR]:=$man/share/man"
   '';
 
   passthru = {
