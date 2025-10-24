From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] blightmud: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:12 +0000
Message-ID: <455402.patch.36c03b6a2db7@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/36c03b6a2db76eed82a774e06727fc37660e8dfd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blightmud/package.nix | 79 +++++++++++++++++++++++++++
 pkgs/games/blightmud/default.nix      | 79 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 +-
 3 files changed, 80 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/bl/blightmud/package.nix
 delete mode 100644 pkgs/games/blightmud/default.nix

diff --git a/pkgs/by-name/bl/blightmud/package.nix b/pkgs/by-name/bl/blightmud/package.nix
new file mode 100644
index 000000000000..aa9341e472c3
--- /dev/null
+++ b/pkgs/by-name/bl/blightmud/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  alsa-lib,
+  openssl,
+  withTTS ? false,
+  speechd-minimal,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "blightmud";
+  version = "5.3.1";
+
+  src = fetchFromGitHub {
+    owner = "blightmud";
+    repo = "blightmud";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9GUul5EoejcnCQqq1oX+seBtxttYIUhgcexaZk+7chk=";
+  };
+
+  cargoHash = "sha256-7cMd7pNWGV5DOSCLRW5fP3L1VnDTEsZZjhVz1AQLEXM=";
+
+  buildFeatures = lib.optional withTTS "tts";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals (withTTS && stdenv.hostPlatform.isLinux) [ speechd-minimal ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  checkFlags =
+    let
+      # Most of Blightmud's unit tests pass without trouble in the isolated
+      # Nixpkgs build env. The following tests need to be skipped.
+      skipList = [
+        "test_connect"
+        "test_gmcp_negotiation"
+        "test_ttype_negotiation"
+        "test_reconnect"
+        "test_is_connected"
+        "test_mud"
+        "test_server"
+        "test_lua_script"
+        "timer_test"
+        "validate_assertion_fail"
+        "regex_smoke_test"
+        "test_tls_init_verify_err"
+        "test_tls_init_no_verify"
+        "test_tls_init_verify"
+      ];
+      skipFlag = test: "--skip " + test;
+    in
+    builtins.concatStringsSep " " (map skipFlag skipList);
+
+  meta = {
+    description = "Terminal MUD client written in Rust";
+    mainProgram = "blightmud";
+    longDescription = ''
+      Blightmud is a terminal client for connecting to Multi User Dungeon (MUD)
+      games. It is written in Rust and supports TLS, GMCP, MSDP, MCCP2, tab
+      completion, text searching and a split view for scrolling. Blightmud can
+      be customized with Lua scripting for aliases, triggers, timers, customized
+      status bars, and more. Blightmud supports several accessibility features
+      including an optional built-in text-to-speech engine and a screen reader
+      friendly mode.
+    '';
+    homepage = "https://github.com/Blightmud/Blightmud";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ cpu ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+})
diff --git a/pkgs/games/blightmud/default.nix b/pkgs/games/blightmud/default.nix
deleted file mode 100644
index 23595aa070c2..000000000000
--- a/pkgs/games/blightmud/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  alsa-lib,
-  openssl,
-  withTTS ? false,
-  speechd-minimal,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "blightmud";
-  version = "5.3.1";
-
-  src = fetchFromGitHub {
-    owner = "blightmud";
-    repo = "blightmud";
-    rev = "v${version}";
-    hash = "sha256-9GUul5EoejcnCQqq1oX+seBtxttYIUhgcexaZk+7chk=";
-  };
-
-  cargoHash = "sha256-7cMd7pNWGV5DOSCLRW5fP3L1VnDTEsZZjhVz1AQLEXM=";
-
-  buildFeatures = lib.optional withTTS "tts";
-
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optionals (withTTS && stdenv.hostPlatform.isLinux) [ speechd-minimal ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
-
-  checkFlags =
-    let
-      # Most of Blightmud's unit tests pass without trouble in the isolated
-      # Nixpkgs build env. The following tests need to be skipped.
-      skipList = [
-        "test_connect"
-        "test_gmcp_negotiation"
-        "test_ttype_negotiation"
-        "test_reconnect"
-        "test_is_connected"
-        "test_mud"
-        "test_server"
-        "test_lua_script"
-        "timer_test"
-        "validate_assertion_fail"
-        "regex_smoke_test"
-        "test_tls_init_verify_err"
-        "test_tls_init_no_verify"
-        "test_tls_init_verify"
-      ];
-      skipFlag = test: "--skip " + test;
-    in
-    builtins.concatStringsSep " " (map skipFlag skipList);
-
-  meta = with lib; {
-    description = "Terminal MUD client written in Rust";
-    mainProgram = "blightmud";
-    longDescription = ''
-      Blightmud is a terminal client for connecting to Multi User Dungeon (MUD)
-      games. It is written in Rust and supports TLS, GMCP, MSDP, MCCP2, tab
-      completion, text searching and a split view for scrolling. Blightmud can
-      be customized with Lua scripting for aliases, triggers, timers, customized
-      status bars, and more. Blightmud supports several accessibility features
-      including an optional built-in text-to-speech engine and a screen reader
-      friendly mode.
-    '';
-    homepage = "https://github.com/Blightmud/Blightmud";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ cpu ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f170b716b22e..9e2ff27b154b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13263,9 +13263,7 @@ with pkgs;
     lua = lua5_1;
   };
 
-  blightmud = callPackage ../games/blightmud { };
-
-  blightmud-tts = callPackage ../games/blightmud { withTTS = true; };
+  blightmud-tts = callPackage ../by-name/bl/blightmud/package.nix { withTTS = true; };
 
   run-npush = callPackage ../by-name/np/npush/run.nix { };
 
