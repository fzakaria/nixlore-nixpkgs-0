From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosspatch: 1.1.15 -> 0-unstable-2026-07-31
Date: Thu, 03 Dec 2026 08:41:35 +0000
Message-ID: <596990.patch.6a0672ff40b7@nixpkgs.nixlore.dev>
In-Reply-To: <596990@nixpkgs.nixlore.dev>
References: <596990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596990/commits/6a0672ff40b7ea99f6d5999cb312bf4960d99a8e
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosspatch/dependencies.json | 122 -------------------
 pkgs/by-name/cr/crosspatch/deps.json         |  92 ++++++++++++++
 pkgs/by-name/cr/crosspatch/package.nix       |  15 ++-
 3 files changed, 103 insertions(+), 126 deletions(-)
 delete mode 100644 pkgs/by-name/cr/crosspatch/dependencies.json
 create mode 100644 pkgs/by-name/cr/crosspatch/deps.json

diff --git a/pkgs/by-name/cr/crosspatch/dependencies.json b/pkgs/by-name/cr/crosspatch/dependencies.json
deleted file mode 100644
index 0d003eaf03de..000000000000
--- a/pkgs/by-name/cr/crosspatch/dependencies.json
+++ /dev/null
@@ -1,122 +0,0 @@
-[
-  {
-    "pname": "CUE4Parse",
-    "version": "1.1.0",
-    "hash": "sha256-OdcUExbfYsWKEveSjyRcYfKgUWh3dw+BHQlP94z6LDI="
-  },
-  {
-    "pname": "DotNetZip",
-    "version": "1.16.0",
-    "hash": "sha256-RlzHkO7DxCvRkr+gpM8Abs34XbovmBTmXfO7LtnE75E="
-  },
-  {
-    "pname": "Infrablack.UE4Config",
-    "version": "0.7.2.97",
-    "hash": "sha256-KoaJXzmFsaQxTRmGfDkFW1votjcmdDouYZANXK4kksw="
-  },
-  {
-    "pname": "K4os.Compression.LZ4",
-    "version": "1.3.6",
-    "hash": "sha256-Vo2ofh0MNkxcvJZUkNPqft/IoA1QcU/awItB2i17rfs="
-  },
-  {
-    "pname": "K4os.Compression.LZ4.Streams",
-    "version": "1.3.6",
-    "hash": "sha256-rnIDo/2WIlA7enlNxXMKyMjRu+VQPHtuCMqK3w1zQf4="
-  },
-  {
-    "pname": "K4os.Hash.xxHash",
-    "version": "1.0.8",
-    "hash": "sha256-ILTWT8NFB7itGpDloJh65B5ZuWHrN2dOUQdm8gNy4W8="
-  },
-  {
-    "pname": "LZMA-SDK",
-    "version": "22.1.1",
-    "hash": "sha256-PI79dMSrLSmoJzQLSFxgfhDqdkyNvdlzFhxWbdrMKXs="
-  },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "3.1.0",
-    "hash": "sha256-cnygditsEaU86bnYtIthNMymAHqaT/sf9Gjykhzqgb0="
-  },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "3.1.1",
-    "hash": "sha256-ByV7aEFjGR4L4Tudg4KaJ96lnzr7RhOxzWGE0p5XFRY="
-  },
-  {
-    "pname": "Microsoft.Win32.SystemEvents",
-    "version": "4.7.0",
-    "hash": "sha256-GHxnD1Plb32GJWVWSv0Y51Kgtlb+cdKgOYVBYZSgVF4="
-  },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
-  },
-  {
-    "pname": "Serilog",
-    "version": "3.1.1",
-    "hash": "sha256-L263y8jkn7dNFD2jAUK6mgvyRTqFe39i1tRhVZsNZTI="
-  },
-  {
-    "pname": "Serilog.Sinks.Console",
-    "version": "5.0.0",
-    "hash": "sha256-UOVlegJLhs0vK1ml2DZCjFE5roDRZsGCAqD/53ZaZWI="
-  },
-  {
-    "pname": "System.CommandLine",
-    "version": "2.0.0-beta4.22272.1",
-    "hash": "sha256-zSO+CYnMH8deBHDI9DHhCPj79Ce3GOzHCyH1/TiHxcc="
-  },
-  {
-    "pname": "System.Drawing.Common",
-    "version": "4.7.0",
-    "hash": "sha256-D3qG+xAe78lZHvlco9gHK2TEAM370k09c6+SQi873Hk="
-  },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "6.0.3",
-    "hash": "sha256-v+FOmjRRKlDtDW6+TfmyMiiki010YGVTa0EwXu9X7ck="
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.5",
-    "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
-  },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.0.0",
-    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
-  },
-  {
-    "pname": "System.Security.AccessControl",
-    "version": "4.7.0",
-    "hash": "sha256-/9ZCPIHLdhzq7OW4UKqTsR0O93jjHd6BRG1SRwgHE1g="
-  },
-  {
-    "pname": "System.Security.Permissions",
-    "version": "4.7.0",
-    "hash": "sha256-BGgXMLUi5rxVmmChjIhcXUxisJjvlNToXlyaIbUxw40="
-  },
-  {
-    "pname": "System.Security.Principal.Windows",
-    "version": "4.7.0",
-    "hash": "sha256-rWBM2U8Kq3rEdaa1MPZSYOOkbtMGgWyB8iPrpIqmpqg="
-  },
-  {
-    "pname": "System.Text.Encoding.CodePages",
-    "version": "4.7.1",
-    "hash": "sha256-OUA8ttAKGgqD5KUwtnO2OewBF/tJI0nO3YcunK5qMPg="
-  },
-  {
-    "pname": "System.Windows.Extensions",
-    "version": "4.7.0",
-    "hash": "sha256-yW+GvQranReaqPw5ZFv+mSjByQ5y1pRLl05JIEf3tYU="
-  },
-  {
-    "pname": "ZstdSharp.Port",
-    "version": "0.7.3",
-    "hash": "sha256-uHmJzDeHPAr0u35lKwBDwWgoybM0ckP0gfSNDmTWcGk="
-  }
-]
diff --git a/pkgs/by-name/cr/crosspatch/deps.json b/pkgs/by-name/cr/crosspatch/deps.json
new file mode 100644
index 000000000000..dbf559575b1e
--- /dev/null
+++ b/pkgs/by-name/cr/crosspatch/deps.json
@@ -0,0 +1,92 @@
+[
+  {
+    "pname": "CUE4Parse",
+    "version": "1.1.0",
+    "hash": "sha256-OdcUExbfYsWKEveSjyRcYfKgUWh3dw+BHQlP94z6LDI="
+  },
+  {
+    "pname": "DotNetZip",
+    "version": "1.16.0",
+    "hash": "sha256-RlzHkO7DxCvRkr+gpM8Abs34XbovmBTmXfO7LtnE75E="
+  },
+  {
+    "pname": "Infrablack.UE4Config",
+    "version": "0.7.2.97",
+    "hash": "sha256-KoaJXzmFsaQxTRmGfDkFW1votjcmdDouYZANXK4kksw="
+  },
+  {
+    "pname": "K4os.Compression.LZ4",
+    "version": "1.3.6",
+    "hash": "sha256-Vo2ofh0MNkxcvJZUkNPqft/IoA1QcU/awItB2i17rfs="
+  },
+  {
+    "pname": "K4os.Compression.LZ4.Streams",
+    "version": "1.3.6",
+    "hash": "sha256-rnIDo/2WIlA7enlNxXMKyMjRu+VQPHtuCMqK3w1zQf4="
+  },
+  {
+    "pname": "K4os.Hash.xxHash",
+    "version": "1.0.8",
+    "hash": "sha256-ILTWT8NFB7itGpDloJh65B5ZuWHrN2dOUQdm8gNy4W8="
+  },
+  {
+    "pname": "LZMA-SDK",
+    "version": "22.1.1",
+    "hash": "sha256-PI79dMSrLSmoJzQLSFxgfhDqdkyNvdlzFhxWbdrMKXs="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "3.1.0",
+    "hash": "sha256-cnygditsEaU86bnYtIthNMymAHqaT/sf9Gjykhzqgb0="
+  },
+  {
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "4.7.0",
+    "hash": "sha256-GHxnD1Plb32GJWVWSv0Y51Kgtlb+cdKgOYVBYZSgVF4="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
+  {
+    "pname": "Serilog",
+    "version": "3.1.0",
+    "hash": "sha256-1CDAp+AjfFjQqoLvKYp/j6pKTUfNOGfKVlWyqCGHo7k="
+  },
+  {
+    "pname": "Serilog",
+    "version": "3.1.1",
+    "hash": "sha256-L263y8jkn7dNFD2jAUK6mgvyRTqFe39i1tRhVZsNZTI="
+  },
+  {
+    "pname": "Serilog.Sinks.Console",
+    "version": "5.0.0",
+    "hash": "sha256-UOVlegJLhs0vK1ml2DZCjFE5roDRZsGCAqD/53ZaZWI="
+  },
+  {
+    "pname": "System.CommandLine",
+    "version": "2.0.0-beta4.22272.1",
+    "hash": "sha256-zSO+CYnMH8deBHDI9DHhCPj79Ce3GOzHCyH1/TiHxcc="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "4.7.0",
+    "hash": "sha256-D3qG+xAe78lZHvlco9gHK2TEAM370k09c6+SQi873Hk="
+  },
+  {
+    "pname": "System.Security.Permissions",
+    "version": "4.7.0",
+    "hash": "sha256-BGgXMLUi5rxVmmChjIhcXUxisJjvlNToXlyaIbUxw40="
+  },
+  {
+    "pname": "System.Windows.Extensions",
+    "version": "4.7.0",
+    "hash": "sha256-yW+GvQranReaqPw5ZFv+mSjByQ5y1pRLl05JIEf3tYU="
+  },
+  {
+    "pname": "ZstdSharp.Port",
+    "version": "0.7.3",
+    "hash": "sha256-uHmJzDeHPAr0u35lKwBDwWgoybM0ckP0gfSNDmTWcGk="
+  }
+]
diff --git a/pkgs/by-name/cr/crosspatch/package.nix b/pkgs/by-name/cr/crosspatch/package.nix
index 744608aede3b..1ecf24b2fb3e 100644
--- a/pkgs/by-name/cr/crosspatch/package.nix
+++ b/pkgs/by-name/cr/crosspatch/package.nix
@@ -3,6 +3,7 @@
   copyDesktopItems,
   fetchFromGitHub,
   lib,
+  dotnetCorePackages,
   makeDesktopItem,
   makeWrapper,
   python3,
@@ -10,13 +11,13 @@
 }:
 let
   name = "crosspatch";
-  version = "1.1.5";
+  version = "0-unstable-2026-07-31";
 
   src = fetchFromGitHub {
     owner = "nockcs";
     repo = "CrossPatch";
-    hash = "sha256-Ux+tLP5Hv8ecnuITMqLiuX0YtF2ENZ7ezi2gNKfuNcM=";
-    tag = version;
+    hash = "sha256-ZOWj2BQXXzDexTg24MbCeZtzFGTfV1KaWjuufZGRbjo=";
+    rev = "1e70e1e381f127844f75b1a459cf875220c12b1e";
   };
 
   python = python3.withPackages (ps: [
@@ -32,7 +33,13 @@ let
     inherit version src;
     pname = "crosspatch-parser";
     sourceRoot = "${src.name}/tools/CrossPatchParser";
-    nugetDeps = ./dependencies.json;
+    nugetDeps = ./deps.json;
+    patchPhase = ''
+      substituteInPlace CrossPatchParser.csproj \
+        --replace-fail net8.0 net10.0
+    '';
+    dotnet-sdk = dotnetCorePackages.sdk_10_0;
+    dotnet-runtime = dotnetCorePackages.runtime_10_0;
     meta.mainProgram = "CrossPatchParser";
   };
 in
