From: "Franz Bettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vapor: init at 4.105.0
Date: Sat, 06 Sep 2025 00:33:55 +0000
Message-ID: <440549.patch.158745de122e@nixpkgs.nixlore.dev>
In-Reply-To: <440549@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549/commits/158745de122e3f802c626de1067ba4c80889addf
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Vapor, a server-side Swift HTTP web framework. This package provides
the Vapor framework source code for use with Swift Package Manager, making
it available for Swift projects within the Nix ecosystem.

The package includes:
- Complete Vapor framework source code
- Package.swift manifest for Swift Package Manager integration
- Auto-update script for maintaining the latest version
---
 pkgs/by-name/va/vapor/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/va/vapor/package.nix

diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
new file mode 100644
index 000000000000..e54d780356d7
--- /dev/null
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -0,0 +1,56 @@
+{ lib, fetchFromGitHub, stdenv, nix-update-script, }:
+
+stdenv.mkDerivation rec {
+  pname = "vapor";
+  version = "4.105.0";
+
+  src = fetchFromGitHub {
+    owner = "vapor";
+    repo = "vapor";
+    rev = "7aa836b77626bf07e71d5f50b9ad87cbe439ed81";
+    hash = "sha256-AyuxnJFUoo+l5xOCyXl74dh/WzH9TiZmNLzPAT0P7uM=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+        runHook preInstall
+        
+        # Install the package sources and manifest for Swift Package Manager integration
+        mkdir -p $out/share/vapor
+        cp -r Sources/ $out/share/vapor/
+        cp Package.swift $out/share/vapor/
+        cp -r README.md LICENSE $out/share/vapor/ 2>/dev/null || true
+        
+        # Create a simple wrapper script for easy Swift Package Manager usage
+        mkdir -p $out/bin
+        cat > $out/bin/vapor-version << 'EOF'
+    #!/bin/sh
+    echo "Vapor ${version}"
+    echo "Sources available at: $out/share/vapor"
+    echo "To use in your Swift project, add the following to your Package.swift:"
+    echo '.package(path: "'$out'/share/vapor")'
+    EOF
+        chmod +x $out/bin/vapor-version
+        
+        runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { attrPath = pname; };
+
+  meta = with lib; {
+    description = "Server-side Swift HTTP web framework";
+    longDescription = ''
+      Vapor is an HTTP web framework for Swift. It provides a beautifully 
+      expressive and easy-to-use foundation for your next website, API, or 
+      cloud project. Built with a non-blocking, event-driven architecture, 
+      Vapor allows you to build high-performant, scalable APIs and HTTP servers.
+    '';
+    homepage = "https://vapor.codes";
+    changelog = "https://github.com/vapor/vapor/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms = with platforms; darwin ++ linux;
+  };
+}
