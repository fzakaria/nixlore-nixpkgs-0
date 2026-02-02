From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] prosody: move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:13 +0000
Message-ID: <486114.patch.01282587b716@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/01282587b716a20e0602dbef879d4d3e2fd8bcd6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pr/prosody/package.nix   | 127 ++++++++++++++++++++++++++
 pkgs/servers/xmpp/prosody/default.nix | 127 --------------------------
 pkgs/top-level/all-packages.nix       |   5 -
 3 files changed, 127 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/by-name/pr/prosody/package.nix
 delete mode 100644 pkgs/servers/xmpp/prosody/default.nix

diff --git a/pkgs/by-name/pr/prosody/package.nix b/pkgs/by-name/pr/prosody/package.nix
new file mode 100644
index 000000000000..6132bb9f901e
--- /dev/null
+++ b/pkgs/by-name/pr/prosody/package.nix
@@ -0,0 +1,127 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  libidn,
+  openssl,
+  makeWrapper,
+  fetchhg,
+  buildPackages,
+  icu,
+  lua,
+  nixosTests,
+  withDBI ? true,
+  # use withExtraLibs to add additional dependencies of community modules
+  withExtraLibs ? [ ],
+  withExtraLuaPackages ? _: [ ],
+  withOnlyInstalledCommunityModules ? [ ],
+  withCommunityModules ? [ ],
+}:
+
+let
+  luaEnv = lua.withPackages (
+    p:
+    with p;
+    [
+      luasocket
+      luasec
+      luaexpat
+      luafilesystem
+      luabitop
+      luadbi-sqlite3
+      luaunbound
+    ]
+    ++ lib.optional withDBI p.luadbi
+    ++ withExtraLuaPackages p
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prosody";
+  version = "13.0.3"; # also update communityModules
+
+  src = fetchurl {
+    url = "https://prosody.im/downloads/source/prosody-${finalAttrs.version}.tar.gz";
+    hash = "sha256-pR7T6+VMGazWOO5fVAFKs2lsEvmf/HWsKT1p8vD/3As=";
+  };
+
+  # The following community modules are necessary for the nixos module
+  # prosody module to comply with XEP-0423 and provide a working
+  # default setup.
+  nixosModuleDeps = [
+    "cloud_notify"
+  ];
+
+  # A note to all those merging automated updates: Please also update this
+  # attribute as some modules might not be compatible with a newer prosody
+  # version.
+  communityModules = fetchhg {
+    url = "https://hg.prosody.im/prosody-modules";
+    rev = "83355cfcad1d";
+    hash = "sha256-v8o2FMUY2dQEQ+G81Ec4RJ7J5Mz5CkXc4iabAAb13L4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    luaEnv
+    libidn
+    openssl
+    icu
+  ]
+  ++ withExtraLibs;
+
+  configureFlags = [
+    "--ostype=linux"
+    "--with-lua-bin=${lib.getBin buildPackages.lua}/bin"
+    "--with-lua-include=${luaEnv}/include"
+    "--with-lua=${luaEnv}"
+    "--c-compiler=${stdenv.cc.targetPrefix}cc"
+    "--linker=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  configurePlatforms = [ ];
+
+  postBuild = ''
+    make -C tools/migration
+  '';
+
+  buildFlags = [
+    # don't search for configs in the nix store when running prosodyctl
+    "INSTALLEDCONFIG=/etc/prosody"
+    "INSTALLEDDATA=/var/lib/prosody"
+  ];
+
+  # the wrapping should go away once lua hook is fixed
+  postInstall = ''
+    ${lib.concatMapStringsSep "\n"
+      (module: ''
+        cp -r ${finalAttrs.communityModules}/mod_${module} $out/lib/prosody/modules/
+      '')
+      (
+        lib.lists.unique (
+          finalAttrs.nixosModuleDeps ++ withCommunityModules ++ withOnlyInstalledCommunityModules
+        )
+      )
+    }
+    make -C tools/migration install
+  '';
+
+  passthru = {
+    communityModules = withCommunityModules;
+    tests = { inherit (nixosTests) prosody prosody-mysql; };
+  };
+
+  meta = {
+    description = "Open-source XMPP application server written in Lua";
+    license = lib.licenses.mit;
+    changelog = "https://prosody.im/doc/release/${finalAttrs.version}";
+    homepage = "https://prosody.im";
+    platforms = lib.platforms.linux;
+    mainProgram = "prosody";
+    maintainers = with lib.maintainers; [
+      toastal
+      mirror230469
+      SuperSandro2000
+    ];
+  };
+})
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
deleted file mode 100644
index 6132bb9f901e..000000000000
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  libidn,
-  openssl,
-  makeWrapper,
-  fetchhg,
-  buildPackages,
-  icu,
-  lua,
-  nixosTests,
-  withDBI ? true,
-  # use withExtraLibs to add additional dependencies of community modules
-  withExtraLibs ? [ ],
-  withExtraLuaPackages ? _: [ ],
-  withOnlyInstalledCommunityModules ? [ ],
-  withCommunityModules ? [ ],
-}:
-
-let
-  luaEnv = lua.withPackages (
-    p:
-    with p;
-    [
-      luasocket
-      luasec
-      luaexpat
-      luafilesystem
-      luabitop
-      luadbi-sqlite3
-      luaunbound
-    ]
-    ++ lib.optional withDBI p.luadbi
-    ++ withExtraLuaPackages p
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "prosody";
-  version = "13.0.3"; # also update communityModules
-
-  src = fetchurl {
-    url = "https://prosody.im/downloads/source/prosody-${finalAttrs.version}.tar.gz";
-    hash = "sha256-pR7T6+VMGazWOO5fVAFKs2lsEvmf/HWsKT1p8vD/3As=";
-  };
-
-  # The following community modules are necessary for the nixos module
-  # prosody module to comply with XEP-0423 and provide a working
-  # default setup.
-  nixosModuleDeps = [
-    "cloud_notify"
-  ];
-
-  # A note to all those merging automated updates: Please also update this
-  # attribute as some modules might not be compatible with a newer prosody
-  # version.
-  communityModules = fetchhg {
-    url = "https://hg.prosody.im/prosody-modules";
-    rev = "83355cfcad1d";
-    hash = "sha256-v8o2FMUY2dQEQ+G81Ec4RJ7J5Mz5CkXc4iabAAb13L4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [
-    luaEnv
-    libidn
-    openssl
-    icu
-  ]
-  ++ withExtraLibs;
-
-  configureFlags = [
-    "--ostype=linux"
-    "--with-lua-bin=${lib.getBin buildPackages.lua}/bin"
-    "--with-lua-include=${luaEnv}/include"
-    "--with-lua=${luaEnv}"
-    "--c-compiler=${stdenv.cc.targetPrefix}cc"
-    "--linker=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  configurePlatforms = [ ];
-
-  postBuild = ''
-    make -C tools/migration
-  '';
-
-  buildFlags = [
-    # don't search for configs in the nix store when running prosodyctl
-    "INSTALLEDCONFIG=/etc/prosody"
-    "INSTALLEDDATA=/var/lib/prosody"
-  ];
-
-  # the wrapping should go away once lua hook is fixed
-  postInstall = ''
-    ${lib.concatMapStringsSep "\n"
-      (module: ''
-        cp -r ${finalAttrs.communityModules}/mod_${module} $out/lib/prosody/modules/
-      '')
-      (
-        lib.lists.unique (
-          finalAttrs.nixosModuleDeps ++ withCommunityModules ++ withOnlyInstalledCommunityModules
-        )
-      )
-    }
-    make -C tools/migration install
-  '';
-
-  passthru = {
-    communityModules = withCommunityModules;
-    tests = { inherit (nixosTests) prosody prosody-mysql; };
-  };
-
-  meta = {
-    description = "Open-source XMPP application server written in Lua";
-    license = lib.licenses.mit;
-    changelog = "https://prosody.im/doc/release/${finalAttrs.version}";
-    homepage = "https://prosody.im";
-    platforms = lib.platforms.linux;
-    mainProgram = "prosody";
-    maintainers = with lib.maintainers; [
-      toastal
-      mirror230469
-      SuperSandro2000
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac5b20e38a95..14e50ae1bd29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8194,11 +8194,6 @@ with pkgs;
 
   dodgy = with python3Packages; toPythonApplication dodgy;
 
-  prosody = callPackage ../servers/xmpp/prosody {
-    withExtraLibs = [ ];
-    withExtraLuaPackages = _: [ ];
-  };
-
   inherit (callPackages ../servers/firebird { })
     firebird_4
     firebird_3
