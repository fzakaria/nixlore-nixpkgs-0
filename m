From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] omegat: migrate to by-name
Date: Thu, 02 Oct 2025 01:47:46 +0000
Message-ID: <447874.patch.d0b5fc24a1c3@nixpkgs.nixlore.dev>
In-Reply-To: <447874@nixpkgs.nixlore.dev>
References: <447874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447874/commits/d0b5fc24a1c3714b277e47d6e0da71a8e3cd641e
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/omegat.nix  | 56 ------------------------------
 pkgs/by-name/om/omegat/package.nix | 56 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 56 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/misc/omegat.nix
 create mode 100644 pkgs/by-name/om/omegat/package.nix

diff --git a/pkgs/applications/misc/omegat.nix b/pkgs/applications/misc/omegat.nix
deleted file mode 100644
index b88bccd32de4..000000000000
--- a/pkgs/applications/misc/omegat.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  jdk,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation {
-  version = "6.0.1";
-  pname = "omegat";
-
-  src = fetchurl {
-    # their zip has repeated files or something, so no fetchzip
-    url = "mirror://sourceforge/project/omegat/OmegaT%20-%20Standard/OmegaT%206.0.1/OmegaT_6.0.1_Without_JRE.zip";
-    sha256 = "sha256-Rj50bzT8k7+GWb0p/ma+zy+PzkF7tB6iV4F4UVAImJg=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-  ];
-
-  unpackCmd = "unzip -o $curSrc"; # tries to go interactive without -o
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r lib docs images plugins scripts *.txt *.html OmegaT.jar $out/
-
-    cat > $out/bin/omegat <<EOF
-    #! $SHELL -e
-    CLASSPATH="$out/lib"
-    exec ${jdk}/bin/java -jar -Xmx1024M $out/OmegaT.jar "\$@"
-    EOF
-    chmod +x $out/bin/omegat
-  '';
-
-  meta = with lib; {
-    description = "Free computer aided translation (CAT) tool for professionals";
-    mainProgram = "omegat";
-    longDescription = ''
-      OmegaT is a free and open source multiplatform Computer Assisted Translation
-      tool with fuzzy matching, translation memory, keyword search, glossaries, and
-      translation leveraging into updated projects.
-    '';
-    homepage = "http://www.omegat.org/";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ t184256 ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/by-name/om/omegat/package.nix b/pkgs/by-name/om/omegat/package.nix
new file mode 100644
index 000000000000..b88bccd32de4
--- /dev/null
+++ b/pkgs/by-name/om/omegat/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  jdk,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation {
+  version = "6.0.1";
+  pname = "omegat";
+
+  src = fetchurl {
+    # their zip has repeated files or something, so no fetchzip
+    url = "mirror://sourceforge/project/omegat/OmegaT%20-%20Standard/OmegaT%206.0.1/OmegaT_6.0.1_Without_JRE.zip";
+    sha256 = "sha256-Rj50bzT8k7+GWb0p/ma+zy+PzkF7tB6iV4F4UVAImJg=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  unpackCmd = "unzip -o $curSrc"; # tries to go interactive without -o
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r lib docs images plugins scripts *.txt *.html OmegaT.jar $out/
+
+    cat > $out/bin/omegat <<EOF
+    #! $SHELL -e
+    CLASSPATH="$out/lib"
+    exec ${jdk}/bin/java -jar -Xmx1024M $out/OmegaT.jar "\$@"
+    EOF
+    chmod +x $out/bin/omegat
+  '';
+
+  meta = with lib; {
+    description = "Free computer aided translation (CAT) tool for professionals";
+    mainProgram = "omegat";
+    longDescription = ''
+      OmegaT is a free and open source multiplatform Computer Assisted Translation
+      tool with fuzzy matching, translation memory, keyword search, glossaries, and
+      translation leveraging into updated projects.
+    '';
+    homepage = "http://www.omegat.org/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ t184256 ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b68b2fe15612..38c02122e06c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12316,8 +12316,6 @@ with pkgs;
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins { });
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
 
-  omegat = callPackage ../applications/misc/omegat.nix { };
-
   openambit = qt5.callPackage ../applications/misc/openambit { };
 
   openbox-menu = callPackage ../applications/misc/openbox-menu {
