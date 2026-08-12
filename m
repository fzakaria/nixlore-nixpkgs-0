From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] rPackages.Rserve: use symlink instead of copying to $out
Date: Wed, 12 Aug 2026 22:46:14 +0000
Message-ID: <552051.patch.33002527931c@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/33002527931cad095f6733d3c07905a2989af15e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix          | 12 +++++++++++-
 pkgs/development/r-modules/patches/Rserve.patch | 14 ++++++--------
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1f531991951e..59cb5732f850 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2222,11 +2222,21 @@ let
     Rrdrand = old.Rrdrand.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
 
     Rserve = old.Rserve.overrideAttrs (attrs: {
-      patches = [ ./patches/Rserve.patch ];
       configureFlags = [
         "--with-server"
         "--with-client"
       ];
+
+      patches = [
+        # Don't try to copy the Rserve binaries into $R_HOME/bin
+        ./patches/Rserve.patch
+      ];
+
+      # Instead, we symlink them into $out/bin
+      postInstall = ''
+        mkdir -p "$out/bin/"
+        ln -s "$out"/library/Rserve/libs/Rserve{,.dbg} "$out/bin/"
+      '';
     });
 
     SAIGEgds = old.SAIGEgds.overrideAttrs (attrs: {
diff --git a/pkgs/development/r-modules/patches/Rserve.patch b/pkgs/development/r-modules/patches/Rserve.patch
index 1ffe17e55420..2afa795de5a6 100644
--- a/pkgs/development/r-modules/patches/Rserve.patch
+++ b/pkgs/development/r-modules/patches/Rserve.patch
@@ -1,15 +1,13 @@
-diff -ru -x '*~' Rserve_orig/src/Makevars.in Rserve/src/Makevars.in
---- Rserve_orig/src/Makevars.in	2013-08-22 06:09:33.000000000 +0900
-+++ Rserve/src/Makevars.in	2014-11-09 21:36:31.184590320 +0900
-@@ -12,8 +12,9 @@
- 	$(CC) -DSTANDALONE_RSERVE -DRSERV_DEBUG -DNODAEMON -I. -Iinclude $(ALL_CPPFLAGS) $(ALL_CFLAGS) $(PKG_CPPFLAGS) $(PKG_CFLAGS) -o Rserve.dbg $(SERVER_SRC) $(ALL_LIBS) $(PKG_LIBS)
+diff --git a/src/Makevars.in b/src/Makevars.in
+index e20c4eb..1013e21 100644
+--- a/src/Makevars.in
++++ b/src/Makevars.in
+@@ -14,8 +14,6 @@ server:	$(SERVER_SRC) $(SERVER_H)
+ 	$(CC) -DSTANDALONE_RSERVE -DRSERV_DEBUG -DNODAEMON -I. -Iinclude $(ALL_CPPFLAGS) $(ALL_CFLAGS) $(PKG_CPPFLAGS) $(EMBED_CPPFLAGS) $(PKG_CFLAGS) -o Rserve.dbg $(SERVER_SRC) $(LDFLAGS) $(ALL_LIBS) $(PKG_LIBS)
  
  # merging to bin/Rserve works only if installed from sources, won't work for binary
 -	-./mergefat Rserve "$(R_HOME)/bin/Rserve"
 -	-./mergefat Rserve.dbg "$(R_HOME)/bin/Rserve.dbg"
-+	mkdir $(out)/bin
-+	-./mergefat Rserve "$(out)/bin/Rserve"
-+	-./mergefat Rserve.dbg "$(out)/bin/Rserve.dbg"
  
  client: config.h
  	cp config.h client/cxx/
