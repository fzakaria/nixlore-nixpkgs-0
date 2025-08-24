From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.distutils-cfg: drop
Date: Sun, 24 Aug 2025 21:07:41 +0000
Message-ID: <436576.patch.f32332afcc1d@nixpkgs.nixlore.dev>
In-Reply-To: <436576@nixpkgs.nixlore.dev>
References: <436576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436576/commits/f32332afcc1d44e18d12e86157c2a9a72c7917a8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distutils-cfg/default.nix  | 42 -------------------
 1 file changed, 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/distutils-cfg/default.nix

diff --git a/pkgs/development/python-modules/distutils-cfg/default.nix b/pkgs/development/python-modules/distutils-cfg/default.nix
deleted file mode 100644
index 89bd84156060..000000000000
--- a/pkgs/development/python-modules/distutils-cfg/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-# global distutils configuration, see http://docs.python.org/2/install/index.html#distutils-configuration-files
-
-{
-  stdenv,
-  python,
-  writeText,
-  extraCfg ? "",
-  overrideCfg ? "",
-}:
-
-let
-  distutilsCfg = writeText "distutils.cfg" (
-    if overrideCfg != "" then
-      overrideCfg
-    else
-      ''
-        [easy_install]
-
-        # don't allow network connections during build to ensure purity
-        allow-hosts = None
-
-        # make sure we always unzip installed packages otherwise setup hooks won't work
-        zip_ok = 0
-
-        ${extraCfg}
-      ''
-  );
-in
-stdenv.mkDerivation {
-  name = "${python.libPrefix}-distutils.cfg";
-
-  buildInputs = [ python ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    dest="$out/${python.sitePackages}/distutils"
-    mkdir -p $dest
-    ln -s ${python}/lib/${python.libPrefix}/distutils/* $dest
-    ln -s ${distutilsCfg} $dest/distutils.cfg
-  '';
-}
