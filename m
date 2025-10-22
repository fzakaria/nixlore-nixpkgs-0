From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] blightmud: migrate to pkgs/by-name
Date: Wed, 22 Oct 2025 00:52:27 +0000
Message-ID: <454406.patch.019a5f0301eb@nixpkgs.nixlore.dev>
In-Reply-To: <454406@nixpkgs.nixlore.dev>
References: <454406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454406/commits/019a5f0301eb294e57f2564624934937d2fa942b
X-GitHub-Login: pyrox0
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
index 000000000000..23595aa070c2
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
+rustPlatform.buildRustPackage rec {
+  pname = "blightmud";
+  version = "5.3.1";
+
+  src = fetchFromGitHub {
+    owner = "blightmud";
+    repo = "blightmud";
+    rev = "v${version}";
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
+  meta = with lib; {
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
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ cpu ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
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
index 354df0f6d281..70b732c21abb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13398,9 +13398,7 @@ with pkgs;
     lua = lua5_1;
   };
 
-  blightmud = callPackage ../games/blightmud { };
-
-  blightmud-tts = callPackage ../games/blightmud { withTTS = true; };
+  blightmud-tts = blightmud.override { withTTS = true; };
 
   npush = callPackage ../games/npush { };
   run-npush = callPackage ../games/npush/run.nix { };
