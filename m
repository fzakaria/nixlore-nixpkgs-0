From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wiseunpacker: 1.3.3 -> 3.1.0
Date: Thu, 26 Nov 2026 21:45:49 +0000
Message-ID: <593867.patch.ae949f08e4a5@nixpkgs.nixlore.dev>
In-Reply-To: <593867@nixpkgs.nixlore.dev>
References: <593867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593867/commits/ae949f08e4a50ffbef8fd65f71cc697ae674268a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mnadareski/WiseUnpacker/releases/tag/3.1.0
---
 pkgs/by-name/wi/wiseunpacker/deps.json   | 61 +++++++++++++++++++-----
 pkgs/by-name/wi/wiseunpacker/package.nix | 13 ++---
 2 files changed, 53 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/wi/wiseunpacker/deps.json b/pkgs/by-name/wi/wiseunpacker/deps.json
index 18d75cd59df9..0af9b6ec7103 100644
--- a/pkgs/by-name/wi/wiseunpacker/deps.json
+++ b/pkgs/by-name/wi/wiseunpacker/deps.json
@@ -1,27 +1,62 @@
 [
+  {
+    "pname": "Blake3",
+    "version": "3.0.2",
+    "hash": "sha256-ZDgpdZQdFjmjyd17MUdFN7W1yL/TCiulNcjnn+PUS4Y="
+  },
+  {
+    "pname": "BouncyCastle.NetCore",
+    "version": "2.2.1",
+    "hash": "sha256-JZF/KqpEZWsHkqV/Ma9VH/eqT7Crz4ajh624PCRiCZQ="
+  },
+  {
+    "pname": "GrindCore",
+    "version": "0.10.0",
+    "hash": "sha256-W3Fc6zYNkNZTegKE4MrwVB8elFRjznE0YYnhSVUzkJ8="
+  },
+  {
+    "pname": "GrindCore.SharpCompress",
+    "version": "0.50.8",
+    "hash": "sha256-oUxCpiOp3HP3opWOzcvZhuG9aBzsUal1yzA4XjaZAtU="
+  },
   {
     "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
+  {
+    "pname": "SabreTools.CommandLine",
+    "version": "1.6.0",
+    "hash": "sha256-04VstSCnhKI5c8HRC2Iz2jYYCaqXMFnBcrAJuOUuO3Y="
   },
   {
-    "pname": "SabreTools.Compression",
-    "version": "0.4.2",
-    "hash": "sha256-yNgHjyodFbkghYvPq3ginDGTX7rQNgcD9tRaWD3mJYM="
+    "pname": "SabreTools.Hashing",
+    "version": "2.2.0",
+    "hash": "sha256-EpGPG8wWWH+cKoJ6iLgJ2yA8ztnt2uIQzymBv9yQv/4="
   },
   {
     "pname": "SabreTools.IO",
-    "version": "1.3.3",
-    "hash": "sha256-UMGpU7g11qFafN+kbDmUt9PXlHg8dPHHZOIz6DuXMEU="
+    "version": "2.4.0",
+    "hash": "sha256-xG40ubgXLhFrqFDeDfaUU3aIrkwJncHL/rC/pdODp+c="
+  },
+  {
+    "pname": "SabreTools.Serialization",
+    "version": "3.3.0",
+    "hash": "sha256-Y0kVti0n9xzdekSMGAwATkgSIN4dYX2ZiJMXl6gXdqA="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
   },
   {
-    "pname": "SabreTools.Matching",
-    "version": "1.3.1",
-    "hash": "sha256-vPIGGneY0Zq/H75lJLtq5PosCozAXp+KRlQQ6OGAYiU="
+    "pname": "System.IO.Hashing",
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
   },
   {
-    "pname": "SabreTools.Models",
-    "version": "1.4.2",
-    "hash": "sha256-lVj05vrE6duaBa0Hq2ZmlSU0iYlp1o69P6TDtf9KPqo="
+    "pname": "System.Memory",
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   }
 ]
diff --git a/pkgs/by-name/wi/wiseunpacker/package.nix b/pkgs/by-name/wi/wiseunpacker/package.nix
index 3a3aea1cd3df..d47efbd518f7 100644
--- a/pkgs/by-name/wi/wiseunpacker/package.nix
+++ b/pkgs/by-name/wi/wiseunpacker/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "WiseUnpacker";
-  version = "1.3.3";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "mnadareski";
     repo = "WiseUnpacker";
     rev = finalAttrs.version;
-    hash = "sha256-APbfo2D/p733AwNNByu5MvC9LA8WW4mAzq6t2w/YNrs=";
+    hash = "sha256-7TKXGI3XO4oLIZCD21xOpxD5bZKiI6Qk+pyLdzo+kQ8=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
@@ -21,14 +21,11 @@ buildDotnetModule (finalAttrs: {
 
   dotnetFlags = [ "-p:TargetFramework=net8.0" ];
 
-  # Rename to something sensible
-  postFixup = ''
-    mv "$out/bin/Test" "$out/bin/WiseUnpacker"
-  '';
-
   nugetDeps = ./deps.json;
 
-  projectFile = "Test/Test.csproj";
+  projectFile = "WiseUnpacker/WiseUnpacker.csproj";
+
+  executables = [ "WiseUnpacker" ];
 
   meta = {
     homepage = "https://github.com/mnadareski/WiseUnpacker/";
