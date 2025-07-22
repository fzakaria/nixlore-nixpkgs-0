From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] carburetor: set the binary path in desktop file exec command
Date: Tue, 22 Jul 2025 14:03:57 +0000
Message-ID: <427457.patch.35c1d426c1e6@nixpkgs.nixlore.dev>
In-Reply-To: <427457@nixpkgs.nixlore.dev>
References: <427457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427457/commits/35c1d426c1e69779f36dad7c8abecc379e87b868
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carburetor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
index 9df7fcaa6f5a..4cccefa0e2c6 100644
--- a/pkgs/by-name/ca/carburetor/package.nix
+++ b/pkgs/by-name/ca/carburetor/package.nix
@@ -62,6 +62,8 @@ python3Packages.buildPythonApplication {
   dontWrapGApps = true;
 
   preFixup = ''
+    substituteInPlace $out/share/applications/io.frama.tractor.carburetor.desktop \
+      --replace-fail "Exec=gapplication launch io.frama.tractor.carburetor" "Exec=$out/bin/carburetor"
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
