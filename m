From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weechat: replace `systemd` with `systemdLibs`
Date: Mon, 08 Sep 2025 19:43:11 +0000
Message-ID: <441289.patch.61bb8888596b@nixpkgs.nixlore.dev>
In-Reply-To: <441289@nixpkgs.nixlore.dev>
References: <441289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441289/commits/61bb8888596bd9a60240f0c7ef29ecfbe1437134
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/weechat/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index cb71425182cd..3cea1541e636 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -32,7 +32,7 @@
   tcl,
   phpSupport ? !stdenv.hostPlatform.isDarwin,
   php,
-  systemd,
+  systemdLibs,
   libxml2,
   pcre2,
   libargon2,
@@ -94,7 +94,7 @@ let
         pcre2
         libargon2
       ]
-      ++ lib.optional stdenv.hostPlatform.isLinux systemd;
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
     }
   ];
   enabledPlugins = builtins.filter (p: p.enabled) plugins;
@@ -113,7 +113,9 @@ stdenv.mkDerivation rec {
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
-  patches = lib.optional gettext.gettextNeedsLdflags ./gettext-intl.patch;
+  patches = lib.optionals gettext.gettextNeedsLdflags [
+    ./gettext-intl.patch
+  ];
 
   outputs = [
     "out"
@@ -137,7 +139,7 @@ stdenv.mkDerivation rec {
     pkg-config
     asciidoctor
   ]
-  ++ lib.optional enableTests cpputest;
+  ++ lib.optionals enableTests [ cpputest ];
 
   buildInputs = [
     ncurses
