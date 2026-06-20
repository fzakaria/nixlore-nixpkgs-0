From: "ximimoments" <valentinomartinezferreira456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] katifetch: init at 13.1
Date: Sat, 20 Jun 2026 00:46:40 +0000
Message-ID: <533468.patch.260cd7a89765@nixpkgs.nixlore.dev>
In-Reply-To: <533468@nixpkgs.nixlore.dev>
References: <533468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533468/commits/260cd7a8976595e9e21e3aeba84fb8809930cda9
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ka/katifetch/package.nix

diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
new file mode 100644
index 000000000000..7b4b23099e02
--- /dev/null
+++ b/pkgs/by-name/ka/katifetch/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, bash
+}:
+
+stdenv.mkDerivation rec {
+  pname = "katifetch";
+  version = "13.1";
+
+  src = fetchFromGitHub {
+    owner = "ximimoments";
+    repo = "katifetch";
+    rev = "main";
+    sha256 = "sha256-Vboo0sGqywGNFxr4n++LOPX2gtXiXE/16oA0UFMRF0c=";
+  };
+
+  # Use makeWrapper to create a reliable entry point
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/katifetch
+    
+    # Copy all files to the share directory
+    cp -r . $out/share/katifetch/
+    
+    # Ensure the main script is executable
+    chmod +x $out/share/katifetch/katifetch.sh
+    
+    # Create the binary using makeWrapper
+    makeWrapper ${bash}/bin/bash $out/bin/katifetch \
+      --run "cd $out/share/katifetch && ./katifetch.sh"
+  '';
+
+  meta = with lib; {
+    description = "A custom fetch script";
+    homepage = "https://github.com/ximimoments/katifetch";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ximimoments ];
+  };
+}
