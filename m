From: "Christopher Harrison" <christopher.harrison@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] chickenPackages_6.eggDerivation: init
Date: Wed, 12 Aug 2026 22:13:31 +0000
Message-ID: <552047.patch.959b52c0c761@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047/commits/959b52c0c761cd40c3d0fe4be419f5482855cc47
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same builder as the CHICKEN 5 one: chicken-install can build and install
an egg offline from an unpacked tarball, and the workaround for
https://bugs.call-cc.org/ticket/1855 is still needed, as 6.0.0 installs
eggs whose .egg carries no version property without one.

Unlike CHICKEN 5, chicken-install now takes a lock in its egg cache even
when building an egg from the current directory, so the cache has to be
pointed at a writable location for the build to work in the sandbox.

overrides.nix is empty for now; entries follow once the whole egg set has
been built.

Assisted-by: Claude Code (claude-opus-5[1m])
---
 .../compilers/chicken/6/default.nix           |  15 +++
 .../compilers/chicken/6/eggDerivation.nix     | 103 ++++++++++++++++++
 .../compilers/chicken/6/overrides.nix         |   4 +
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/development/compilers/chicken/6/eggDerivation.nix
 create mode 100644 pkgs/development/compilers/chicken/6/overrides.nix

diff --git a/pkgs/development/compilers/chicken/6/default.nix b/pkgs/development/compilers/chicken/6/default.nix
index 5a655ed9cc09..2d7cc69501da 100644
--- a/pkgs/development/compilers/chicken/6/default.nix
+++ b/pkgs/development/compilers/chicken/6/default.nix
@@ -1,9 +1,24 @@
 {
   lib,
   newScope,
+  fetchurl,
 }:
 lib.makeScope newScope (self: {
 
+  fetchegg =
+    {
+      pname,
+      version,
+      sha256,
+      ...
+    }:
+    fetchurl {
+      inherit sha256;
+      url = "https://code.call-cc.org/egg-tarballs/6/${pname}/${pname}-${version}.tar.gz";
+    };
+
+  eggDerivation = self.callPackage ./eggDerivation.nix { };
+
   chicken = self.callPackage ./chicken.nix { };
 
 })
diff --git a/pkgs/development/compilers/chicken/6/eggDerivation.nix b/pkgs/development/compilers/chicken/6/eggDerivation.nix
new file mode 100644
index 000000000000..f2a26d3d2ff4
--- /dev/null
+++ b/pkgs/development/compilers/chicken/6/eggDerivation.nix
@@ -0,0 +1,103 @@
+{
+  callPackage,
+  lib,
+  stdenv,
+  chicken,
+  makeWrapper,
+}:
+{
+  src,
+  buildInputs ? [ ],
+  chickenInstallFlags ? [ ],
+  cscOptions ? [ ],
+  ...
+}@args:
+
+let
+  nameVersionAssertion =
+    pred: lib.assertMsg pred "either name or both pname and version must be given";
+  pname =
+    if args ? pname then
+      assert nameVersionAssertion (!args ? name && args ? version);
+      args.pname
+    else
+      assert nameVersionAssertion (args ? name && !args ? version);
+      lib.getName args.name;
+  version = if args ? version then args.version else lib.getVersion args.name;
+  # chicken-install takes a lock in its egg cache even when building an egg from
+  # the current directory, and the cache defaults to a location under HOME,
+  # which is not writable in the sandbox. The cache itself stays empty: with
+  # -cached, chicken-install builds the unpacked egg in place.
+  eggCacheSetup = ''
+    export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
+    mkdir -p "$CHICKEN_EGG_CACHE"
+  '';
+  overrides = callPackage ./overrides.nix { };
+  override = if builtins.hasAttr pname overrides then builtins.getAttr pname overrides else lib.id;
+in
+(stdenv.mkDerivation (
+  {
+    pname = "chicken-${pname}";
+    inherit version;
+    propagatedBuildInputs = buildInputs;
+    nativeBuildInputs = [
+      chicken
+      makeWrapper
+    ];
+    buildInputs = [ chicken ];
+
+    strictDeps = true;
+
+    env = {
+      CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
+    }
+    // (args.env or { });
+
+    buildPhase = ''
+      runHook preBuild
+      ${eggCacheSetup}
+      chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      ${eggCacheSetup}
+      export CHICKEN_INSTALL_PREFIX=$out
+      export CHICKEN_INSTALL_REPOSITORY=$out/lib/chicken/${toString chicken.binaryVersion}
+      chicken-install -cached -host ${lib.escapeShellArgs chickenInstallFlags}
+
+      # Patching generated .egg-info instead of original .egg to work around
+      # https://bugs.call-cc.org/ticket/1855, which is still unfixed in 6.0.0:
+      # eggs without a version property in their .egg get installed without one.
+      csi -e "(write (cons '(version \"${version}\") (read)))" < "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info" > "${pname}.egg-info.new"
+      mv "${pname}.egg-info.new" "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info"
+
+      for f in $out/bin/*
+      do
+        wrapProgram $f \
+          --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \
+          --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
+          --prefix PATH : "$out/bin:${chicken}/bin:$CHICKEN_REPOSITORY_PATH"
+      done
+
+      runHook postInstall
+    '';
+
+    dontConfigure = true;
+
+    meta = {
+      inherit (chicken.meta) platforms;
+    }
+    // args.meta or { };
+  }
+  // removeAttrs args [
+    "name"
+    "pname"
+    "version"
+    "buildInputs"
+    "meta"
+  ]
+)).overrideAttrs
+  override
diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
new file mode 100644
index 000000000000..6fd595d49c39
--- /dev/null
+++ b/pkgs/development/compilers/chicken/6/overrides.nix
@@ -0,0 +1,4 @@
+{ }:
+# Per-egg fixups, keyed by egg name; see ../5/overrides.nix for the shape.
+{
+}
