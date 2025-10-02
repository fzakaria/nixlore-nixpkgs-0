From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] treewide: standardize on beamPackages.extend
Date: Thu, 02 Oct 2025 16:50:30 +0000
Message-ID: <448033.patch.8dd0372b6f2a@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033/commits/8dd0372b6f2a5ff8c57889c4f1e10a9d5a053115
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sonic-pi/default.nix | 10 ++++------
 pkgs/by-name/le/lexical/package.nix          |  3 +--
 pkgs/by-name/mi/mix2nix/package.nix          |  7 +++----
 pkgs/by-name/pl/plausible/package.nix        |  1 -
 pkgs/by-name/ra/rabbitmq-server/package.nix  |  9 ++++-----
 pkgs/servers/mobilizon/default.nix           |  1 -
 pkgs/servers/pleroma/default.nix             |  1 -
 pkgs/top-level/all-packages.nix              |  8 ++------
 8 files changed, 14 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index 87e1aefabc8d..11cedbaa1368 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -19,8 +19,6 @@
   reproc,
   platform-folders,
   ruby_3_2,
-  erlang,
-  elixir,
   beamPackages,
   alsa-lib,
   rtmidi,
@@ -73,8 +71,8 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
     ruby
-    erlang
-    elixir
+    beamPackages.erlang
+    beamPackages.elixir
     beamPackages.hex
   ];
 
@@ -224,8 +222,8 @@ stdenv.mkDerivation rec {
     fi
 
     # Remove runtime Erlang references
-    for file in $(grep -FrIl '${erlang}/lib/erlang' $out/app/server/beam/tau); do
-      substituteInPlace "$file" --replace '${erlang}/lib/erlang' $out/app/server/beam/tau/_build/prod/rel/tau
+    for file in $(grep -FrIl '${beamPackages.erlang}/lib/erlang' $out/app/server/beam/tau); do
+      substituteInPlace "$file" --replace '${beamPackages.erlang}/lib/erlang' $out/app/server/beam/tau/_build/prod/rel/tau
     done
   '';
 
diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
index b17a109e656f..5f3ebdeed22c 100644
--- a/pkgs/by-name/le/lexical/package.nix
+++ b/pkgs/by-name/le/lexical/package.nix
@@ -2,7 +2,6 @@
   lib,
   beamPackages,
   fetchFromGitHub,
-  elixir,
   nix-update-script,
   versionCheckHook,
 }:
@@ -34,7 +33,7 @@ beamPackages.mixRelease rec {
 
   postInstall = ''
     substituteInPlace "$out/bin/start_lexical.sh" \
-      --replace-fail 'elixir_command=' 'elixir_command="${elixir}/bin/"'
+      --replace-fail 'elixir_command=' 'elixir_command="${beamPackages.elixir}/bin/"'
 
     mv "$out/bin" "$out/libexec"
     makeWrapper "$out/libexec/start_lexical.sh" "$out/bin/lexical" \
diff --git a/pkgs/by-name/mi/mix2nix/package.nix b/pkgs/by-name/mi/mix2nix/package.nix
index 145e0685c798..f3be5eedc4bc 100644
--- a/pkgs/by-name/mi/mix2nix/package.nix
+++ b/pkgs/by-name/mi/mix2nix/package.nix
@@ -2,8 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  elixir,
-  erlang,
+  beamPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,8 +16,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-hD4lpP8GPkNXuMMDOOTEmy+rOwOSCxQwR0Mjq8i4oDM=";
   };
 
-  nativeBuildInputs = [ elixir ];
-  buildInputs = [ erlang ];
+  nativeBuildInputs = [ beamPackages.elixir ];
+  buildInputs = [ beamPackages.erlang ];
 
   buildPhase = "mix escript.build";
   installPhase = "install -Dt $out/bin mix2nix";
diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
index 33ed6a68dd9b..9313ae32117a 100644
--- a/pkgs/by-name/pl/plausible/package.nix
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -12,7 +12,6 @@
   brotli,
   tailwindcss_3,
   esbuild,
-  ...
 }:
 
 let
diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index 997478adf5e2..660d517bfe62 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
+  beamPackages,
   stdenv,
   fetchurl,
-  erlang,
-  elixir,
   python3,
   libxml2,
   libxslt,
@@ -27,7 +26,7 @@
 let
   runtimePath = lib.makeBinPath (
     [
-      erlang
+      beamPackages.erlang
       getconf # for getting memory limits
       socat
       gnused
@@ -62,8 +61,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    erlang
-    elixir
+    beamPackages.erlang
+    beamPackages.elixir
     libxml2
     libxslt
     glibcLocales
diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
index 2ffcfc1bec52..2d0de84a77cf 100644
--- a/pkgs/servers/mobilizon/default.nix
+++ b/pkgs/servers/mobilizon/default.nix
@@ -10,7 +10,6 @@
   nixosTests,
   nixfmt,
   mobilizon-frontend,
-  ...
 }:
 
 let
diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index 067fb069e436..f6aa5e00338f 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -12,7 +12,6 @@
   pkg-config,
   glib,
   fetchpatch,
-  ...
 }:
 
 beamPackages.mixRelease rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b68b2fe15612..790aa1733ce1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1719,7 +1719,6 @@ with pkgs;
   lukesmithxyz-bible-kjv = callPackage ../applications/misc/kjv/lukesmithxyz-kjv.nix { };
 
   plausible = callPackage ../by-name/pl/plausible/package.nix {
-    elixir = elixir_1_18;
     beamPackages = beamPackages.extend (self: super: { elixir = elixir_1_18; });
   };
 
@@ -2214,7 +2213,6 @@ with pkgs;
   mkspiffs-presets = recurseIntoAttrs (callPackages ../tools/filesystems/mkspiffs/presets.nix { });
 
   mobilizon = callPackage ../servers/mobilizon {
-    elixir = beam.packages.erlang_26.elixir_1_15;
     beamPackages = beam.packages.erlang_26.extend (self: super: { elixir = self.elixir_1_15; });
     mobilizon-frontend = callPackage ../servers/mobilizon/frontend.nix { };
   };
@@ -3890,7 +3888,6 @@ with pkgs;
   tautulli = python3Packages.callPackage ../servers/tautulli { };
 
   pleroma = callPackage ../servers/pleroma {
-    elixir = elixir_1_17;
     beamPackages = beam.packages.erlang_26.extend (self: super: { elixir = elixir_1_17; });
   };
 
@@ -9987,9 +9984,8 @@ with pkgs;
 
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
-  rabbitmq-server = callPackage ../by-name/ra/rabbitmq-server/package.nix rec {
-    erlang = erlang_27;
-    elixir = elixir_1_17.override { inherit erlang; };
+  rabbitmq-server = callPackage ../by-name/ra/rabbitmq-server/package.nix {
+    beamPackages = beam27Packages.extend (self: super: { elixir = elixir_1_17; });
   };
 
   rethinkdb = callPackage ../servers/nosql/rethinkdb {
