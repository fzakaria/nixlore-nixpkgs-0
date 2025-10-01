From: "Peritia" <Peritia@peritia.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nbtexplorer: added package
Date: Wed, 01 Oct 2025 06:40:29 +0000
Message-ID: <447651.patch.35a399b68728@nixpkgs.nixlore.dev>
In-Reply-To: <447651@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651/commits/35a399b68728b285efc9a21a2912b305b0b38b44
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbtexplorer/default.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/nb/nbtexplorer/default.nix

diff --git a/pkgs/by-name/nb/nbtexplorer/default.nix b/pkgs/by-name/nb/nbtexplorer/default.nix
new file mode 100644
index 000000000000..d7664069684e
--- /dev/null
+++ b/pkgs/by-name/nb/nbtexplorer/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchzip, mono, gtk2, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "nbtexplorer";
+  version = "2.8.0";
+
+  src = fetchzip {
+    url = "https://github.com/jaquadro/NBTExplorer/releases/download/v${version}-win/NBTExplorer-${version}.zip";
+    sha256 = "sha256-T0FLxuzgVHBz78rScPC81Ns2X1Mw/omzvYJVRQM24iU=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ mono ];
+  buildInputs = [ gtk2 ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r * $out/bin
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
+    # I won't call myself a maintainer since this didn't receive updates 
+    # in 8 Years but if it ever updates count me in as the maintainer
+    maintainers = with maintainers; [ ];
+  };
+}
