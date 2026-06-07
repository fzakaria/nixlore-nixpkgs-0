From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] svn2git: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:13 +0000
Message-ID: <529310.patch.b865a68d53a4@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/b865a68d53a427d013a5eb61b28642d13c079dd1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/svn2git/default.nix    | 49 -------------------
 pkgs/by-name/sv/svn2git/package.nix           | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 49 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/version-management/svn2git/default.nix
 create mode 100644 pkgs/by-name/sv/svn2git/package.nix

diff --git a/pkgs/applications/version-management/svn2git/default.nix b/pkgs/applications/version-management/svn2git/default.nix
deleted file mode 100644
index c839b01239c0..000000000000
--- a/pkgs/applications/version-management/svn2git/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ruby,
-  makeWrapper,
-  git,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "svn2git";
-  version = "2.4.0";
-
-  src = fetchFromGitHub {
-    owner = "nirvdrum";
-    repo = "svn2git";
-    rev = "v${version}";
-    sha256 = "sha256-w649l/WO68vYYxZOBKzI8XhGFkaSwWx/O3oVOtnGg6w=";
-  };
-
-  nativeBuildInputs = [
-    ruby
-    makeWrapper
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out
-    cp -r lib $out/
-
-    mkdir -p $out/bin
-    substituteInPlace bin/svn2git --replace '/usr/bin/env ruby' ${ruby}/bin/ruby
-    cp bin/svn2git $out/bin/
-    chmod +x $out/bin/svn2git
-
-    wrapProgram $out/bin/svn2git \
-      --set RUBYLIB $out/lib \
-      --prefix PATH : ${git}/bin
-  '';
-
-  meta = {
-    homepage = "https://github.com/nirvdrum/svn2git";
-    description = "Tool for importing Subversion repositories into git";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "svn2git";
-  };
-}
diff --git a/pkgs/by-name/sv/svn2git/package.nix b/pkgs/by-name/sv/svn2git/package.nix
new file mode 100644
index 000000000000..e5aadb8e949a
--- /dev/null
+++ b/pkgs/by-name/sv/svn2git/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ruby,
+  makeWrapper,
+  gitSVN,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "svn2git";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "nirvdrum";
+    repo = "svn2git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w649l/WO68vYYxZOBKzI8XhGFkaSwWx/O3oVOtnGg6w=";
+  };
+
+  nativeBuildInputs = [
+    ruby
+    makeWrapper
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r lib $out/
+
+    mkdir -p $out/bin
+    substituteInPlace bin/svn2git --replace '/usr/bin/env ruby' ${ruby}/bin/ruby
+    cp bin/svn2git $out/bin/
+    chmod +x $out/bin/svn2git
+
+    wrapProgram $out/bin/svn2git \
+      --set RUBYLIB $out/lib \
+      --prefix PATH : ${gitSVN}/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/nirvdrum/svn2git";
+    description = "Tool for importing Subversion repositories into git";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "svn2git";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30674f248999..c5ccebe79d5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1209,10 +1209,6 @@ with pkgs;
     libsForQt5.callPackage ../applications/version-management/svn-all-fast-export
       { };
 
-  svn2git = callPackage ../applications/version-management/svn2git {
-    git = gitSVN;
-  };
-
   inherit (haskellPackages) git-annex;
 
   inherit (haskellPackages) git-brunch;
