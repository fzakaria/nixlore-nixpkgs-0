From: "Peritia" <Peritia@peritia.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nbtexplorer: use fetchFromGitHub instead
Date: Wed, 01 Oct 2025 06:40:32 +0000
Message-ID: <447651.patch.08032442c1ed@nixpkgs.nixlore.dev>
In-Reply-To: <447651@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651/commits/08032442c1ed3fdb972b26918892568cba55b348
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbtexplorer/default.nix | 46 -----------------
 pkgs/by-name/nb/nbtexplorer/package.nix | 65 +++++++++++++++++++++++++
 2 files changed, 65 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/nb/nbtexplorer/default.nix
 create mode 100644 pkgs/by-name/nb/nbtexplorer/package.nix

diff --git a/pkgs/by-name/nb/nbtexplorer/default.nix b/pkgs/by-name/nb/nbtexplorer/default.nix
deleted file mode 100644
index b847897941ee..000000000000
--- a/pkgs/by-name/nb/nbtexplorer/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  fetchzip,
-  mono,
-  gtk2,
-  lib,
-}:
-stdenv.mkDerivation rec {
-  pname = "nbtexplorer";
-  version = "2.8.0";
-
-  src = fetchzip {
-    url = "https://github.com/jaquadro/NBTExplorer/releases/download/v${version}-win/NBTExplorer-${version}.zip";
-    sha256 = "sha256-T0FLxuzgVHBz78rScPC81Ns2X1Mw/omzvYJVRQM24iU=";
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [mono];
-  buildInputs = [gtk2];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r * $out/bin
-
-    cat > $out/bin/nbtexplorer <<EOF
-    #!/usr/bin/env bash
-
-    if [ -z "$GTK2_RC_FILES" ] && [ -f "$HOME/.gtkrc-2.0" ]; then
-      export GTK2_RC_FILES="$HOME/.gtkrc-2.0"
-    fi
-
-    export LD_LIBRARY_PATH="${gtk2}/lib:\$LD_LIBRARY_PATH"
-    exec ${mono}/bin/mono "$out/bin/NBTExplorer.exe" "\$@"
-    EOF
-
-    chmod +x $out/bin/nbtexplorer
-  '';
-
-  meta = with lib; {
-    description = "NBT editor for Minecraft game data";
-    homepage = "https://github.com/jaquadro/NBTExplorer";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [Peritia-System];
-  };
-}
diff --git a/pkgs/by-name/nb/nbtexplorer/package.nix b/pkgs/by-name/nb/nbtexplorer/package.nix
new file mode 100644
index 000000000000..c7c75dec2900
--- /dev/null
+++ b/pkgs/by-name/nb/nbtexplorer/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  mono,
+  gtk2,
+  msbuild,
+  iconv,
+  lib,
+}:
+stdenv.mkDerivation rec {
+  pname = "nbtexplorer";
+  version = "2.8.0";
+
+  src = fetchFromGitHub {
+    owner = "jaquadro";
+    repo = "NBTExplorer";
+    rev = "v${version}-win";
+    sha256 = "uOoELun0keFYN1N2/a1IkCP1AZQvfDLiUdrLxxrhE/A=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [gtk2];
+
+  nativeBuildInputs = [mono msbuild];
+
+  preBuild = ''
+    # Convert vendor files to UTF-8 using iconv
+    for f in NBTExplorer/Vendor/Be.Windows.Forms.HexBox/*.cs; do
+      iconv -f WINDOWS-1252 -t UTF-8 "$f" > "$f.tmp" && mv "$f.tmp" "$f"
+    done
+  '';
+
+  buildPhase = ''
+    msbuild NBTExplorer/NBTExplorer.csproj \
+      /p:Configuration=Release \
+      /p:UseSharedCompilation=false \
+      /p:CodePage=65001
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp NBTExplorer/bin/Release/NBTExplorer.exe $out/bin/
+
+    cat > $out/bin/nbtexplorer <<EOF
+    #!/usr/bin/env bash
+
+    if [ -z "$GTK2_RC_FILES" ] && [ -f "$HOME/.gtkrc-2.0" ]; then
+      export GTK2_RC_FILES="$HOME/.gtkrc-2.0"
+    fi
+
+    export LD_LIBRARY_PATH="${gtk2}/lib:\$LD_LIBRARY_PATH"
+    exec ${mono}/bin/mono "$out/bin/NBTExplorer.exe" "\$@"
+    EOF
+
+    chmod +x $out/bin/nbtexplorer
+  '';
+
+  meta = with lib; {
+    description = "NBT editor for Minecraft game data";
+    homepage = "https://github.com/jaquadro/NBTExplorer";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [Peritia-System];
+  };
+}
