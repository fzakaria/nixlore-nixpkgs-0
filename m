From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcupsfilter: replace execvpe with execve on Darwin
Date: Mon, 23 Mar 2026 20:20:23 +0000
Message-ID: <502797.patch.54f60bfa88c9@nixpkgs.nixlore.dev>
In-Reply-To: <502797@nixpkgs.nixlore.dev>
References: <502797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502797/commits/54f60bfa88c9dfa00c28d53321388a911af9ab5a
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcupsfilters/execve.patch | 11 +++++++++++
 pkgs/by-name/li/libcupsfilters/package.nix  |  8 ++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/libcupsfilters/execve.patch

diff --git a/pkgs/by-name/li/libcupsfilters/execve.patch b/pkgs/by-name/li/libcupsfilters/execve.patch
new file mode 100644
index 000000000000..264aec3b77d9
--- /dev/null
+++ b/pkgs/by-name/li/libcupsfilters/execve.patch
@@ -0,0 +1,11 @@
+--- a/cupsfilters/ghostscript.c
++++ b/cupsfilters/ghostscript.c
+@@ -629,7 +629,7 @@ gs_spawn (const char *filename,
+     }
+ 
+     // Execute Ghostscript command line ...
+-    execvpe(filename, gsargv, envp);
++    execve(filename, gsargv, envp);
+     if (log) log(ld, CF_LOGLEVEL_ERROR,
+ 		 "cfFilterGhostscript: Unable to launch Ghostscript: %s: %s",
+ 		 filename, strerror(errno));
diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
index 1ab40fcbd691..984b9fb4ca0e 100644
--- a/pkgs/by-name/li/libcupsfilters/package.nix
+++ b/pkgs/by-name/li/libcupsfilters/package.nix
@@ -61,7 +61,9 @@ stdenv.mkDerivation {
       url = "https://github.com/OpenPrinting/libcupsfilters/commit/b69dfacec7f176281782e2f7ac44f04bf9633cfa.patch";
       hash = "sha256-rPUbgtTu7j3uUZrtUhUPO1vFbV6naxIWsHf6x3JhS74=";
     })
-  ];
+  ]
+  # build on platforms without execvpe
+  ++ lib.optional stdenv.hostPlatform.isDarwin ./execve.patch;
 
   nativeBuildInputs = [
     autoreconfHook
@@ -89,7 +91,9 @@ stdenv.mkDerivation {
     "--with-ippfind-path=${lib.getExe' cups "ippfind"}"
     "--enable-imagefilters"
     "--with-test-font-path=${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
-  ];
+  ]
+  # build on platforms without execvpe (path to Ghostscript must be absolute)
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--with-gs-path=${lib.getExe ghostscript}";
   makeFlags = [
     "CUPS_SERVERBIN=$(out)/lib/cups"
     "CUPS_DATADIR=$(out)/share/cups"
