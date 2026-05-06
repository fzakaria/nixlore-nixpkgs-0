From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] signond: add plugin wrapper
Date: Wed, 06 May 2026 15:50:18 +0000
Message-ID: <517355.patch.b6d89eb58a24@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355/commits/b6d89eb58a24706d68dd9d4d44242109cf451a47
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Marie Ramlow <me@nycode.dev>
---
 .../development/libraries/signond/default.nix | 64 +++++++++++--------
 .../development/libraries/signond/wrapper.nix | 27 ++++++++
 2 files changed, 65 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/libraries/signond/wrapper.nix

diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
index 5339947dce60..6c668a51b6ad 100644
--- a/pkgs/development/libraries/signond/default.nix
+++ b/pkgs/development/libraries/signond/default.nix
@@ -6,37 +6,49 @@
   qtbase,
   wrapQtAppsHook,
   doxygen,
+  makeWrapper,
+  symlinkJoin,
+  plugins ? [ ],
 }:
 
-stdenv.mkDerivation {
-  pname = "signond";
-  version = "8.61-unstable-2023-11-24";
+let
+  unwrapped = stdenv.mkDerivation {
+    pname = "signond";
+    version = "8.61-unstable-2023-11-24";
 
-  # pinned to fork with Qt6 support
-  src = fetchFromGitLab {
-    owner = "nicolasfella";
-    repo = "signond";
-    rev = "c8ad98249af541514ff7a81634d3295e712f1a39";
-    hash = "sha256-0FcSVF6cPuFEU9h7JIbanoosW/B4rQhFPOq7iBaOdKw=";
-  };
+    # pinned to fork with Qt6 support
+    src = fetchFromGitLab {
+      owner = "nicolasfella";
+      repo = "signond";
+      rev = "c8ad98249af541514ff7a81634d3295e712f1a39";
+      hash = "sha256-0FcSVF6cPuFEU9h7JIbanoosW/B4rQhFPOq7iBaOdKw=";
+    };
 
-  nativeBuildInputs = [
-    qmake
-    doxygen
-    wrapQtAppsHook
-  ];
+    nativeBuildInputs = [
+      qmake
+      doxygen
+      wrapQtAppsHook
+    ];
 
-  buildInputs = [ qtbase ];
+    buildInputs = [ qtbase ];
 
-  preConfigure = ''
-    substituteInPlace src/signond/signond.pro \
-      --replace "/etc" "@out@/etc"
-  '';
+    preConfigure = ''
+      substituteInPlace src/signond/signond.pro \
+        --replace "/etc" "@out@/etc"
+    '';
 
-  meta = {
-    homepage = "https://gitlab.com/accounts-sso/signond";
-    description = "Signon Daemon for Qt";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
+    meta = with lib; {
+      homepage = "https://gitlab.com/accounts-sso/signond";
+      description = "Signon Daemon for Qt";
+      maintainers = [ ];
+      platforms = platforms.linux;
+    };
   };
-}
+in
+if plugins == [ ] then
+  unwrapped
+else
+  import ./wrapper.nix {
+    inherit makeWrapper symlinkJoin plugins;
+    signond = unwrapped;
+  }
diff --git a/pkgs/development/libraries/signond/wrapper.nix b/pkgs/development/libraries/signond/wrapper.nix
new file mode 100644
index 000000000000..fd53783ac9ff
--- /dev/null
+++ b/pkgs/development/libraries/signond/wrapper.nix
@@ -0,0 +1,27 @@
+{
+  makeWrapper,
+  symlinkJoin,
+  signond,
+  plugins,
+}:
+
+symlinkJoin {
+  name = "signond-with-plugins-${signond.version}";
+
+  paths = [ signond ] ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/signond \
+      --set SSO_PLUGINS_DIR "$out/lib/signond/" \
+      --set SSO_EXTENSIONS_DIR "$out/lib/signond/extensions/"
+
+    rm $out/share/dbus-1/services/com.google.code.AccountsSSO.SingleSignOn.service
+
+    substitute ${signond}/share/dbus-1/services/com.google.code.AccountsSSO.SingleSignOn.service $out/share/dbus-1/services/com.google.code.AccountsSSO.SingleSignOn.service \
+      --replace-fail ${signond} $out
+  '';
+
+  inherit (signond) meta;
+}
