From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] dotnetCorePackages.sdk_11_0: 11.0.100-rc.1.26425.128 -> 11.0.100-rc.2.26504.105
Date: Wed, 28 Oct 2026 16:14:09 +0000
Message-ID: <580113.patch.d88eeee1f12c@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/d88eeee1f12ce09a9d62da77a18b0308e876a38f
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e9f2fed541f73046e38d988cf2657885a67995a)
---
 .../compilers/dotnet/11.0/deps.json           |  39 +-
 .../compilers/dotnet/11.0/release-info.json   |   6 +-
 .../compilers/dotnet/11.0/release.json        |  14 +-
 .../compilers/dotnet/11.0/releases.nix        | 460 +++++++++---------
 4 files changed, 241 insertions(+), 278 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/11.0/deps.json b/pkgs/development/compilers/dotnet/11.0/deps.json
index 2a81fe140673..fe51488c7066 100644
--- a/pkgs/development/compilers/dotnet/11.0/deps.json
+++ b/pkgs/development/compilers/dotnet/11.0/deps.json
@@ -1,38 +1 @@
-[
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "ad444ad0f4db461eaad472c84b90f1594c59f25fb6700ba059da77b927e6f195",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/11.0.0-rc.1.26420.103/runtime.linux-arm64.microsoft.netcore.ilasm.11.0.0-rc.1.26420.103.nupkg",
-    "version": "11.0.0-rc.1.26420.103"
-  },
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "d28b0d1677d01ffec30752cb9a9244722455ed12eadce2511fda23411c2a5184",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/11.0.0-rc.1.26420.103/runtime.linux-arm64.microsoft.netcore.ildasm.11.0.0-rc.1.26420.103.nupkg",
-    "version": "11.0.0-rc.1.26420.103"
-  },
-  {
-    "hash": "sha256-r97ufXjz84IvWsY/qU6+4urBA7bpdDx9+40+mGgEhDI=",
-    "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/11.0.0-rc.1.26420.103/runtime.linux-x64.microsoft.netcore.ilasm.11.0.0-rc.1.26420.103.nupkg",
-    "version": "11.0.0-rc.1.26420.103"
-  },
-  {
-    "hash": "sha256-LBXcj0pd6gJrMNKwAU0hmlZ7ecxhpuvIhBbDW0rMWvo=",
-    "pname": "runtime.linux-x64.Microsoft.NETCore.ILDAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/11.0.0-rc.1.26420.103/runtime.linux-x64.microsoft.netcore.ildasm.11.0.0-rc.1.26420.103.nupkg",
-    "version": "11.0.0-rc.1.26420.103"
-  },
-  {
-    "pname": "runtime.osx-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "19dcbdfb9a840a82bb4683244ab2a0938bce3c02c8ce624e78da9da24e41fdf6",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/11.0.0-rc.1.26420.103/runtime.osx-arm64.microsoft.netcore.ilasm.11.0.0-rc.1.26420.103.nupkg",
-    "version": "11.0.0-rc.1.26420.103"
-  },
-  {
-    "pname": "runtime.osx-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "fc83ade45e02b0663fe28e1fa90ae756a3d9c317c6cea40516687a6850be9cf8",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/11.0.0-rc.1.26420.103/runtime.osx-arm64.microsoft.netcore.ildasm.11.0.0-rc.1.26420.103.nupkg",
-    "version": "11.0.0-rc.1.26420.103"
-  }
-]
+[]
diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
index ae677c9abd29..7931a31b459f 100644
--- a/pkgs/development/compilers/dotnet/11.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/11.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-vr3snmmfkEQcSQOB77pCoeytjpcFslyhLW1OIhC2MW0=",
-  "artifactsUrl": "https://ci.dot.net/public/source-build/Private.SourceBuilt.Artifacts.11.0.100-rc.1.26420.103.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-tZdXkFc7PsGmhP/ZQS/usuF7UQ5aKrfflZludQikeBk="
+  "tarballHash": "sha256-2/hI2GIq1WbVxdu+v/V2DKPkvjdTYeDalLsqZomRN3U=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.11.0.100-rc.1.26425.128.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-QF6sx1wHL0JFukkb34DwvbcS/hUlknkCDgJ6Qi+zP8Q="
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
index 9e7e5cd034b5..80b13a368807 100644
--- a/pkgs/development/compilers/dotnet/11.0/release.json
+++ b/pkgs/development/compilers/dotnet/11.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "11.0.0-rc.1",
+  "release": "11.0.0-rc.2",
   "channel": "11.0",
-  "tag": "v11.0.100-rc.1.26425.128",
-  "sdkVersion": "11.0.100-rc.1.26425.128",
-  "runtimeVersion": "11.0.0-rc.1.26425.128",
-  "aspNetCoreVersion": "11.0.0-rc.1.26425.128",
+  "tag": "v11.0.100-rc.2.26504.105",
+  "sdkVersion": "11.0.100-rc.2.26504.105",
+  "runtimeVersion": "11.0.0-rc.2.26504.105",
+  "aspNetCoreVersion": "11.0.0-rc.2.26504.105",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "3551975be08744f0418857c5bed8ab1545c5dd47",
-  "officialBuildId": "20260825.28"
+  "sourceVersion": "820230c386db5b0106c5430b3e5aee92a7826bf5",
+  "officialBuildId": "20261004.5"
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
index 3e31b966816f..9161a7a4c08b 100644
--- a/pkgs/development/compilers/dotnet/11.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/11.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "11.0.0-rc.1.26425.128";
-      hash = "sha512-uPsCerTJyOiCI7tfVUTSxOFmnp+VeAW/69+Fv42qACSpp9rhur9cvWquPvPx0Zn3OEzUvdPtRYAyRBdVY3ZYXw==";
+      version = "11.0.0-rc.2.26504.105";
+      hash = "sha512-jxEYa7j7K3jdMa0oT9a02/uJxtRkrICF9DtCs812I0nQh0bzL2iYubfMzQnOfk+njeghwVBeyvPWVKxUW+UEYw==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "11.0.0-rc.1.26425.128";
-      hash = "sha512-8Jahn0cZslR6IJGAG8TfNuytUDfuvFLaVmySbrIaK5jV6aHA9ZF7TE7OenuJ7HI+tOz1kVSZFWeHhSz5svV9wQ==";
+      version = "11.0.0-rc.2.26504.105";
+      hash = "sha512-bMGXx36yTcOIcRccd10UKDFiKT+oGbhv7O2x21TOGk+qFZNifDZ8Bf/LcCS3T7+JpA6LyFfhycIP1T097uCTIQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "11.0.0-rc.1.26425.128";
-      hash = "sha512-dZ/pOWV+VA1F8U1wUQJAvTcA7yyNPd4r3Xbr61qy1T97n5lX1AXr9Zexz6zyb91axZAhF2+UFoTUmKRSYJsP6g==";
+      version = "11.0.0-rc.2.26504.105";
+      hash = "sha512-h1BaL3BsuIasSJ3C5wpmvkmTeUnQLldvfMai872E9d2IQSjsx78SHWlyiYmEsvtEei0n2EqJn4hjWia3xyFOPw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "11.0.0-rc.1.26425.128";
-      hash = "sha512-50X/bSzzuI83Nihc+As8dP+9LpYxnx/z77eXs7giPmvPAoqY73uJuUOJUvyuUKP7cejnDjK1yIfuu5idGSuM7w==";
+      version = "11.0.0-rc.2.26504.105";
+      hash = "sha512-GQj3+oSv9KyVTQchR5QvE5+YiTwefivhR7Ug02xba//nyn2MfFP/zY+jGYgzn8RQQTAX1TRwBx8fVW4BMr5QHQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "11.0.0-rc.1.26425.128";
-      hash = "sha512-h4Lb45Xvx/satTfgQDWqnRTPvXYUDoAbhECi7P3UvEQJ+6/ds+Q0wZuFNeKdaGkJSDGQBFYXEQQhpYvcjIxYDg==";
+      version = "11.0.0-rc.2.26504.105";
+      hash = "sha512-O7jZ+dUrugPLv4HOHhNIkOvFiXlDfwtSDWq7dDGHMzsOdAuNG64RBQCEvLEaIxfpWDj/nr5imEL/8b9aA4oBQg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-rc.1.26425.128";
-      hash = "sha512-IhkhoUu9QFuaPvj+xouXXOInU1bazgYuwjYRHOdvvgvS7FpHT12G2BU8XhhaiUPqEZ1FdGI/D40mJyK1CvaNOQ==";
+      version = "11.0.0-rc.2.26504.105";
+      hash = "sha512-C33EHQmEOKqMVN2XjbYvnOP3Es6J1bORvWJizO/qBZvryXrQS0ireuHS8P2rxkqGlLsvzZTLWrtXtIYraNem4Q==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-MXamavgxPIuX9MCsQJKfaSOO0cWDJMJQNoxazjM5oSpMGDDmVH9PNBnQqhsKV3sKNPC6Kc+kzYht0BVXZrLAvw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-XxQwTXiZzBn7X8B3M/lAfl4PC/0gYfp0bdWPYsM3n+sjm3JGCutXNu7v+q6c5v24M3mS8vY6edxHD25w9+3AJA==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-b1vOv5csjimGfY/RYcG3//FM1jaInyL+A65U1/p3qfG5L1LxNOj31Q6EmHEO/9HRCUqa2SCwoC+ZuMckqvv73Q==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-JzEZRNFdYLktEHRK3ypD2kMavoGQ3bZMHbYr6GOMuX9Gg0GyzA4c/3gfpBIybGdEaJ23TPeeVJnCYCsBGky8Aw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-emPGSJ71cJopLbkc956vyI19qDikp6Rob3WVJSBz/JBoYnDBd4KFFwKFw7yOCzQdgJ52bz5apYpOrdf0ZupTcA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-hTMpYTm3X/Idl8bFlFDKRooegyhzCqNPLkYbn4Tq99s96eUoWtb9i+OzlajfniREfdYFICNRLgmulyjSP/bXFQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ad0TOIiCRRK/9ZIphF8G3XgkjOVOgvLfLLWjDzYC9QSstZ3q5mxf3ihU8mpZ5gqYFGesDhdJNBxaAkbV/2MnbA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-lQDa/N2n9fET92E6GZTep4l87dfPOk+Ym84E8HJ8uUbjA9o0DB0I7SUVTSy9gfANjkWXRr6M9MeLoKOPCw+OIg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-Ri6KqeDkRtfS1eMTwsBhX0DsZwxsCKZqoNTU+LOvcnytQAy6MIq38KdPqry0HMOt3DWZs3FkU1eM2QB709snYg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-R+QLUJqwo7idy5D0NAoP9uRfPWtEsELbbKCHLfmjVnoDyD2uOAP3J9X9ygVTGzulvXtxn7Gl2t6vd0pF60NMMQ==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-j1FDgPY3JgC9Qo46f7HqH5h85yuRqimXw/jinQIckh+xMN+Bqbx1DPV8a1LX9zXr24pb64hLyAjO3LUec4AMfQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-LrtFjdn8P2vh37okmzsUR+tL+MTVkNbzacPlm3CWgtZp2t7efnU+gsHJYPec5yenLao8G/mOYid37wM6/xFNMw==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-laCtx7zVetfzdQJRQ3xR3SEUdubWMGhVDWMDnoOMJD5fCHkAg/kpvnHuKCeZL3NpFY57PieSD1oMne3jpQhRZQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-h3Xl0kR88iOyLKNI3Sye3TYNojpIXvCpTHV1pHIqux0ybiL0aTEPgsfXyQ3gM0Kh6da4OtU34VR6yqm26NtUYg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ZqZ++ABE3+UOBkpTcWiP2G/uTPJ+HeyS47j7B4v/Xu6ebmLTGtexEJOQ1w5gsGxUKmrdBtbipIaE+0J87rWXSg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-QC+TyPu1XCPDKgathTNXtwCbfx6INxnS/QSrDFx17d0DalxDSLGY6UoMsn3Fvhab/ngqe+wi9zNKzcKI9SiLRQ==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-uzR+ncX45PQrthDF9esNyNLe6qZH50HuK6MarUmmM6QBGdKDndUv0e2lFDR0pbeSrK3USRB5O1rPOywk8vPA9w==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-HgIQdVjy725GEujmnfuQXTl+/7Nqyw5HLdtNWRUmNbiSSP8K3qe4QKhB2qyHUlTifeGoNBJQxnCASGIE2c5h1A==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-DgIFZua40Vqv8Vq63eFjvmTGHm9QW4sWLguFiP2I+n5/7cHSl6e6d/BvqUWafz8Sq9gd0IJtM9bHRmVhZeWF+Q==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-eL7g1hsNcbfi9QAxXLV66DGVdekg1jiNbuh0MC/UrUNxYIPUvAN0e2FstI7SVidQCtaclBrMlCrNQyjjbk1jhg==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-2TvIoFSDGvqsiZjCUxchJxjeFrqaEPSCCEamG0d2rM8BhttKs0XM4bWfrEVh9SA5eD+WZICtu0cN93FdRDZj/A==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-sVWv6e4um0YuMxn5Ow9ipuycsdpYQJlvzqg6FtOMrp44YjOku02WRdPEBuOno/ovhCeb+zpIdx22OATrDfJmnw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ZmwA1ignNmB4a0uG2wL6W02iFkAtaI6lNQDtC3q1m08gFJA2ddDWeHk/ARg6BQ8I89V8Ih+TEZabZKNb/VGNLQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-9GYuRIHvgOLeVzDihNGmTcVFc1BhQJyowM6Oju6AiE38VeJIdzl7GU7ezcTZlVvh2wJTN21jJgEaYjaezSqBng==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-wpZmNTHCde6fK4SCNzKfC178z8a4lCbZbg0eA+nFcCSy0zjwBhCog9K/QNDcJfkn/yLiQG4A8YoAtvlGyRGk8g==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-kSjWH5TR6G9p7bMO6x2R1UAr3f7HfCQNPzpU1ZnVL72BSGPNNx5Y0Mo1UEvpDMZ3cRJ3N4dGorUW9WlTagf27A==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-xySNWQKhoB8O/2qMtE727wTqkYVzNNUpHhPRNsmqYhCT8GWPalM+aczF7EzstrlFynkYImIiv0+JsSH1LKyFZQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-yLqI19MBlNRmSyBbSXVJTvLpzIoEj/mm2OlteqxjCjfsQXjiZp/pFm6/Sta+2OAq1xGmfGd0Vw/NN4qiZVlPnQ==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-qo9YUKZBynvvTq55mtILsrP6KFpopAp8lR1l6pQ3IJcDxFN6stK+jhxM9MYn2ZCTCP0efkynL2P7h4uqAetPIg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-m128r9VtNe1u9GueWKP1yvdLq1z18rD5fynfvCfxbnIVT6kdrr1eZGE1R5jJduEvZyG5mz9m7/wLgcD5lbx2Kw==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ld62RDxw+aCEEwTAf08+65u7SUbYeJUy6xj5+KOoEiy82kOwY8981iX9arpzCvWsD0a5H4cNaQjJHpxKIT6NSQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-gKO+JNzjGPLdIsYkXd6/aLXSwOXa7QVqMnjAGQzzpRrCViX4eOA9AnhauEvpItGKg79nWLBtgVC7Ca0ccKMDnQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-SY2zwiqC9rS1u0eWcCcV7lxm7G/WH66KbeFyPxuDpL8pW3L6n7dUkF8sVo7utreirybeTjdVcFvgbLQGjnvO2g==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-cSDoyC5rH5db5G55jtVpGSJSV1kwBNNSng89XaqHIBzXl9BpsNTQ/jpeUd8YbG001ZlJP+oM5J3UpBoogm2h6Q==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-CnexmN/RVZL0XJgOARL/IhqomdwqsfmWUCgUg4cc5Kb6QQiH+GNlhJkt4sZPvO24F8JOUFtHMbq0JQGEB+A/gg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-xA0CXQq6PQEfblPZSm5D99wN7t2aiS/W8VQXCN+zDMtT8RtXFVY1ciHqcXSP7OtIRwAS80hBPABHIaoyRuB47A==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-EHTWXUr/MqYfbC43D/D5XfQ7Y03exPV5/r1Iyd+iK5nsBc8VUEE5hY+55gyWOtdbSOdXMqbP8QxSJU620aTBEw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-akSxcWoynMnbtF+Q0nIqxkyw/paS3BWqP6nCMJQDQD8QTQTM9JT2vX1rFDEyiv6V/lxkimnLS23tnq6GF+UJ0A==";
       })
     ];
   };
@@ -165,452 +165,452 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-aPJdF1IY1yDdJdms12o7dJANg2LJQ1fX8rEjCY/ep1FM2nGJ6ceM2awAFlk4kktolPxJUQZnNyCfW9pt+7XDVQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-IrqxSBHQ0VhHD/8jiUpXY2BaX+Ll3GdXG1ta9pM1ioDb0wkiq44Z/+PdzerFw+MSlq5OSyUJ9nQt4Zk8jddXsQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-D1+3g8nilMgtZlA7geri/ItvN1f94I/NVDfx1NHlq6DxReOXGcqzgAU1v0+7+TdNc7XYwaOsUOARNfQxuUjD6w==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-+4LHr8JN7ynqi1hQZYMiNbtPOjcn8WoP2SGHifN2YCghxZq0NJw3k0jUxoPVjbWSGplnGmJwYoH9itXfWSoxIA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-mQfR4VezBRo8Vy/xBbdho4VE2Cmb7jRvOJ+CFf/9d4JD7+pEBuYtr3sWhczxzq9QaqhqcvWIuoH3dYclaMNrgg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-XRDzMcAAmXtrRko4FiH5pwYDo8kGPTcbkr3ZbdEEa9N7r14eFSYmJ75WCGq9eb54kkm1ajXSa7K5/HZfJ+ElSw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ofw6h8xgdoXruGCDb6xB9Voj5sXt144HAlXDUMmyUQITfFln5y9pU22zMLuAIyHVOAwM/8sIx/U/IxCIwPD0vw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-+DK0ve2M4IRL0GP3lMkWxCDYSNKGrSWb4dglgaNEHWL6UAYuq1/dUQFsRIZfVMSZZIQoCE8PeotZAlA3tZBcAw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-XS8wJtKF9rUJ7iVJep1QRWmLEJA3VAqcDjNKclLmGj5/J5KdPP0nI0iG90gHm0jIsVJv/m47PUowrSFqw1ar5Q==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-OCe0U4g+UnMYeE4QcQvxmj/9e8ongElr0Ds7H19p3EPq4Vlc5yAsp4Flx2Ux0H9eSYeOZgT+uQGOfvavbXnn5A==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-yBOMiAOwHclMXFUJVru9XZoRstBoPsm6D+Dza+xAGJYbv2aAdbwVVOdYn3ivESCf8ZtoxDTRpBo9rM1LMKQsGw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-2hsEUJ4MQt4ufogSq7iLu9gm5SvehdTGlW3oDuYSXj/1hCGXxsqonRBs9kzHq4JNIYTl0eXYwo1N0pjrLehlIg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-W8L8MxW/CWG+IiookQbjpf4nasZ+LDtcOPaGvva4RwfmDwPpTJeEDLvOu2V1PGYYg2Yu9NeT5SoX3OWU7++Ehw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-SDBvQ2FJkLKqS4G91w6S8bHdaVr2Mo6Ko3jEluGDikIiyjjIBnF+DmvkeOV1m3rOBFWrMVzGctsiDfF00lMFmg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ioxs7p+Y00LNYHh7cR003eLfqbnMcUCccor5IeaJ6d7oNBrJu5pcQZRakvOVwis1MuX3FqXu+cMdLEMNj6EIPg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-uTSLzhuvhWslzfmO6uSUNDCDKGLVCfbFJbh7TygL+4T5x6askggK6DFLZCUzdAKqtOL4v4jK/3pEauW1vMIezg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ABuveKbA9DkoQZr0XKDAaokcg2ua4FcuO5s58HYwTgCD2USGG/rSu6+FvX9NeCQIMURjIOFJ0d8pw0GZtDVizQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-t7oBd84N6ZoAftuNBrEwRBnDjTPCuufpq+KXsbh0ltoEuYj7bQMx12xr6E9UTTsxM9gISH7fN//0lggr1c4iVQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-3DLRjy+lcOkWnoZslWANjc1q3+32ABhuJtn4gX4xk0lW3XpS8RvzF46DIMqtDmjvLYNjGW4YnSu38ZijERygoA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-zFcF6DwKdH+Z1SLTJT+NB19NkWsVawVNhsXTLlRyqoM8uAWcS2IJ3JRlS4w+OHFCcVF7Kq7cgw813yNmfu8jsQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-iN0um3Ns8MhhTuOjNA3nhuTK76lsn48p2WZ32n+uxpclxudbqNv6Lnv8FPUw4p0AW/3dAYFiFKTbJuJ9ge206g==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-/9Ae+bVRuAZYG7q1sqhYBOocbLzJTvieyh1gDUjTAdNYIsJr+MphEszes1aKsVvkMW4jNO3+vGIjkMpbxuLs0Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-qljfPxAtH7TAgF8H92IIJWhLNg2tak27+ap8B7Vrvnhi58xhFHPPw2t5rGI9/chSPCE3/c1iA34EPAACZDiXOA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-wqWQYurvaq0htkknYblNKL+xy/nzVzV9UYAIyuFUVf35pK0fcuZcHAkeGVqqDmPSywDxaC6bSoJpp9miwbtbYQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-HgncrwcE32D5qvru5zbNMhHaVeQXIF6AvNEheh5BAV54htAPyXu2BPvQFm7GcX3BEi1JgXl9vEZTkie9sMixfg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-rWOxzM8IuQmToVJ+8uA7NKyEeNf8rAcgy5auxizgNG++HLkomeJexo/wCBZIgnU9zJZVZy0qVHkE6tmKC1M26Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-IvljUhLpkRuz4ZfxU1hp2Lx2a6V2PqZXi9m24+odkz0ezG5Vkd2Jnn5pNbpwGoCFBTb/bq2A2eWciW9hDqDLGw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-FmhP3ArsHYHeEmJ2C2HlDZXsIaWDokZMkeifTL0cPQQc+h2/4SRjQz4/E/9Dnz3k5kYBGU3cKXHVTqjnxr6U1Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-R8yFdZ85WMPXakViHaJtYbob9hUL75mQOs+BM8fPdam8YvglBsTA1xPlRZUXXCrXDfy7cfAAjphmMj77OFk8Lw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-I/4Y9EbjVCQ+wT/L5sxCtUjVgFyJwBgrMm/cYMy2uepGXG5ELHCwLVQG0Ro2hCsfFpVbUf/pQDFrUiacP/vwKA==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-AEHYyd8k10BdoQZzeswN2dWL47xtoQIm2UvtX6SesGL0+7J4dQFPFM13cBL8g9tDfZBBxcE713LP33HTYgxKGw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-QwUTSe4cEJ9jJ6nThwmJ++EZh+6tK1q/KLsaiE1t3JiPvBdxc/ak0n0037rjMaNh6ZiikThv7Y7SzScm6urU5w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-Zq/poOKedESQ2T6ZgcUkAQyjJisG4z6xQ/Cy2nGbSLx7D4gb0Aoi2zQJ3P69aNuynuoeGp0VDQM3NJOM4Cet/g==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-mHwpJ8jV1POU97SGF6h/MSZ17U7/xhWl4aZo+nfOX7lnqUmIUvfD8+FU7WiTg8SAqUYbseNfT94d2OFHNdTfUA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-J4gLUPvq/iW80jeGfiSnob/u5QPY0oZOvcmMw5NZ02LG0jfpLxUFmg9FeriVpjkOSPi/t+4xJ2euOud+EzO3wA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-/C7kDewTIZgPdJ/qXRrNgm1t7EhyR0O8yK3ZTVqaCJmhl5uKmklMtmraFSa8E3sEj801IQ7qTNjK2hxEUEIXOg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-/SabDCicwjMqkHnPwLhSGxIIwYlfy0NmVSakM8p/GCw99nYKeQlRjY7SxetyoMXb4rhAiVQjlIzit1L9nc1VFg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-3BJRgwgQz3jUK3xwPVh+GNkh9lQFMYSH7iyqfYj/KFRgPoLmHhegmLFPzvCDdkXyoiyxxercLWFHDN68ssTt8w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-j3T36gvzqVEbovEEqpYk78fj1acMjoMIfdVuj9ebLVMYxyHvEWy5RvXzMsKDDqct5U0EyRy2MfiWJ5KBXMRJXg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-jhBPlv9qbAW26EQh5pp8BmJ3wS+1VhkBdBvnTWqGUYclNSYyUquI7D+J5o+ev/MZFa4NkO75Jr2X/pEyBjQ1iA==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-7Au7xcFf2soxy4A/GTGXc9I1bLsPqHbyy1dgqrjJvmqitUUYQJZd002ylQZiMF1t88vTsj0XblC2TiNlVCYEAQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-wQJnL2FJx3NdT+HyPlq5uiguDk5R5wajV0p3Xmmc1Hic/0UleVfEfxAcb5ywpsrfSb9m37nlnBdaqP9nK4XaHw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-Ya9Ur4wk8Sg6kWHzUOp6zhKoYQ3DjhKmacJU1YwtpHMXocWzO1HZg+1zMwyqGivApQ+fPrpd10exoO+M0EcgCw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-r+YXyFjVbKgKsLN0oj4IJGLum+Nsctk3clpIDLEGbZm0DCBPDLhfwHWvCOmthyNf4Ac2lkpL+1qoXVEu5cEQNg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-arhqz8omlmqroUuCDapl0k/FQxPdIjJiR7IzN0ZZ4b7YYibTpV1s/4dBZJYJonMvpJ+NQdrd7OppJaMRZFx0jQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-Uus0q98tUOcahR2PL2t2A49HmvLZRDlNEm8j/SYMEyeFVksHzmDD4TrZtikh5RbjXwa1FSqzm/dAxnWTlgCKXg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-JLPMDFAnfA49S5aPi/LToXuIPVWnh3NrvLyEOD9EEfNoO/jnm+H9HcBQ4U1RLYSrpwmQ4GLatF93E1JavTSqlA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-3JxkDpnrHRj7ArxdhezoxteW6j4LWAekPbAn9LfcNiRWhFWiy+LZT9DuAg9v6eQQ916u/5dC+lWyj8Bl9DBiMA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-VoptYXc/K2TkjaBjhWhIclvi23gUhDS3l2BN3q8dGby1ptN2K25UhN8xTewNBjJGURolmQMiApznQ3DqhE8ANg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-YOl5tyuGZgQu6OdP17ZU1OFDpwQgkdULogSXf6ybl5+aAp9eM5WDHaf3ZOl06U2Wr61ry7n/EVkrk3vIK4TngQ==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-mWPJy/+0gGGYbCmkZttaz5iWjqNyx+1pPWowckBkmePPPYoWtO7TJhaHyoYQ6nncJ7oSzekbj8W3Hz30pJGiXw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-fCzZ2CazY9kvcDhVmh3Q6o/wveQ59shkWPxLmFLxCBz4icx8p+JJY8erFrqRvHkPE1tCmh0gKX273OR3pc0F+g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-K8l9hbErzL/WQHOpihiHKlfMRnyLGmSwu1bFT/3d8r+b1bG7rbpuQj3PPd5YvzRal7vdAKIZyvpZndQBivvVkw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-VyqeAcX7IRbHQqFOOIxOyNX1MnMeyeQ8CWsFmkQpIrsyZ/Hp8XFxoZhEIDv83ly+u0ZCw39X/Ax709vSn8a6lA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-PPp/wFOVZH6iC4Dv+vLtzz55hUo5qcqudvRbrOEV/VWyCCdkUesjpH33atJV1vbVkXzLixI2FKWfnrapcUeqOQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-8zeY0kGUkywon7fYGQjd+D94TX8qGwbeFqmpY+cyv9gfLSZxB6tyuWzEwebXGTosloXRX4Z62rx+tGkssvRZ9Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-4e5QgalnYn2/E0UTvfOIY4bqxX9xgXT3CdggU9iTdkUFCvsxMQcX6VtEA5TuYB8zVRFUjJZb0qd1gWHBYERlFQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-fX4yaTMuZ9qrAs9X8MhoKwkndoZuM2Tk/wZmlYaDonbz5qHMStjG22SzQhcEQRB3fuKgN2Tl9/spZGM6JBskuQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-TyLljZYlOLZFktCJGLT+topp12ab4Y46o+uqQ4a5xS0uUm1nta7ScatfQRGGa/G6YcaHFZEDtxEbXvOkY3JuSw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-jv2uE2waq0k4SaaUfWyAvGBPzu8Ya5gZ07Ou+6V2XrOWUS9eCjc8s77ptkAbFT/2C/Oj9xeiuGkbaoMg9PCmuw==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ihFD6fFZ28k7RaklvQWOAsIlSuuxUhY4d70MITdh+adQ6jAlBbhTYD1huLmn6Tbg+zum/tlVi2+MRFsIUPBIyQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-A2mytG36vwyQ1bOCYUIvKZLrcDq1QKUvQcJpDZ7l4Vp3lQBF6kIOlY5N+3n0LsdX/XZfGnvk4RWZ8Brn9UJmZw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-RpkI5jtZFnGYR2dCD3wCUtzAsUNl4RjYyRh/s8ZPDnW4bMU0ndSl+i9gsDbBjoFYemNgzTzpH/L3peu/7oi+tw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-DMeiUvmrqrSs60cMKH4VC1/WvU6tGiyZKQHiXWm2KxInYiDwCh2defePaqRZHwvB8Z1ccglKSn/NlOsXuIulYw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-8YDlh3uvkz2aBjFZAqTJeCkBERaDOpy5If2IOIMp+CGPaxQj616ysbEDupCaU6RhaIpQqszZ605G7EeETDtCCw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-IA3i9Hj2x8gKHX8VjzoQa/+65K5KH/EzcZ9Wi9QI+vBJ6pTwq1fLV6+Cj8g/OB7ZBn1zlZRRqSOOLX6xlk2GyQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-OGibzmVR9AcwKXNoDHd/x5RAg81nWmOyTpsKjpMkqfIdO2BWGRAJTs2R94BBiyVPbPM9RUaq0UEA0Jq6qK/n2Q==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-aJo0Oz7fCT2HcYdkkgtRDWkqlTJtkfYVvbPQ4yeyORHo/T+/YCCXs0LIoPUAzBJQqiU89kzCZJHPO7mLmcYqdQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-z3FHmUYVCIByKipp55JT7apT/3HL3LQJgpTtAYL7VBIJc7x4I2DUSBEsln53MtvNHJZPtsg4PKUkLSqku7Epvw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-Hyj3r6GnXAhcnaO0G6jpctmtVmhelXrMGuFzH+dGCEqd18nljqma2jUH7114EE5LYRiseKSjTjek6YHoci6k3Q==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-1nnTZrfQAhgywbzr5ASt05TAic1s4rgyMhp5mpjPhnCUTVf0yPKzMVNgb/VyT6+vghPkBio2vdhFc7iZCUopWQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-KdeE9r1Z5Ycg5/Jlzk01WmFn19bxi2RCVkay/AkwmcJwcQn+SAT+W5AID3MSj47ufe19KMzoPxWeUMyaZWPDcA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-wmLLvEJuHeUs2f4w5YyfS1ywcygeUNFZakp5+mzxjWLX2on4XC1gbw0NtJrs8GDjBbqhpaAnsLxJxhexGxpzuA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-KM7081/iOdLX2Cnmhnb7sE4FGtn6YayFXZaQ/N9CYBl5kkLs7J6nhxFcp9uFPz+cdWRBQAgf8qrT2hYktbrdfw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-pOSkrwaTm7uHHSPF8qJliCLg11xUQItxTTZTsk8GXMD4BLLqmtiV+uBMDTqyDAYXJfTv2HJeE3ssunr5mFfg5A==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-lXX3Jk42asq7OI3w2Kmn3bgvHumEdHt+1UCKOunXPnYRlP5iHGkeUHWJSZoFIUCsSrDoxmzFERJZbwQ3Q1U7ag==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-iYEe5GSO4w9Z9ZHoC9kh9rI8oaKFbvXDAXLift+aZ4O3Qo70AXPv0zkej/Qtw/xFzpkiNAegbDu53pOM9+KdSA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-95pdkYxud+GfdqzZNZjr80EfUKaR6L50T6e7Y6cLaXAYfBpPgUAwkMa+0vQpPep8PFhCydXsU3E2h6Jf17INAw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-owUbkgkUpb0wvy9mBH+k8hNRh4qh0kA1XURjAnIt3OjycTpS67NmK1fwsUff194NssoTKVeJtPbu2v0h6un43g==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-d+pmJf1qwYIefBy8OagZjqRvlViWGRKXHomd5X4E0QQHAiFogVy3k10/4h9Z7DoNzXQcfQpDk1HqKaHq5r7W/A==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-YIcCrCWf1MpI+0/C2c3AqqVCZAkCnRKRJPfPkDunFnEcYRyjGFdSRC5Ul3iDH3Uc1MNffh1H5x6X5FQcsXWlrw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-PTIrQTTQ/EeFEbIUt5U53PunlN9tmKIuqbEuc/sw1q26bLOvVQwDH72q+/P5LGLXhSw1g2PCvoOf4cpqBOwgEw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-ZABWRbdtnijJbZlyfZ4h4GsHS4AHU8vfeBnVlmKzQusO+Uyu8td70eMLk35Pt2VZxWVG/Ls9t7v7IiO1jRvRnQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-IxiChLmDUzN4peLCSzyUUGKOW2CEJU7uhEC09dWtcWOPPFc0JQ+WNVzI81ofObn0TV9FLQiNsN3oz6AKG7EX/g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-WfdKjInxiZhPlwUdZkGhdfaG6h4pmnwYc64R/beIit1DmcI/erzoWSK2/raYf9+usFpDoGa6OaWl7nbEPPGCyA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-lQQeg6JC0jp6mAXd/RCRTrR0hsZ6DII0Zuwe/INfPoBvfNQpub30eNxEBGP8WaqXZUxAqx2KR7l3kR5stMEWcQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-OtfpAxwkmLQZeN/UA5KKJpGZ+PMY9fsucSJ4RMiD/t8nyGCHtj3raTfx9pQvIbPaouU8NnFBrQzuoXXzOANoyA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-q0Six7eJWkCBH8+bn1ZJtqlFLw+ACUxbZbz0uFjsG4Du58HOp7dxq3CAnJTiRiz2yD9l8m5ttHWbhDx2megv5Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-u6Za5XLGPDF+eqyXef6C9nFZ3ZlXCJFuhH4vI2hlsVM4FiMhtUTmG+NWxY2u1ytnWPfwkzfWa5jaTIYbGzOgBQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-/uJXwGUiAZ7ZsvcjBfx9tTRZFHBVlUfnpiyGqGeyHDVIwyQkfajyBM8a4WkTnll7tku/96ZfOXQsLZOqRH64iw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-EFhvvHZQQHiDYOdizRDc6D0slh0Az6jw5Mvd+NG9N6saOUMdwiHE05Skz3Hv/dPjB2/KfgXbwWJyN0IODEFddg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-mzd/NwhuUsTjuHkyiE7/ny52owY1DIcOnZCrFgjJipssz5VFOvdMRAAvl5ll/FKr9nHFiamrG5C4DywYY32y2w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-6Kzs4gSYg+8BpRj0a62WsuFtLhOIj10at4eCwtY0qPyUS23fw235Me+bvtYhe0/+5H85jfaKhuIcYWzyaWhAxQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-7IZhKQYTQgIf62BpGE8+LmWnecMZRpoGFSmKkQcvRf6o9kDPpn6RahdkbWGe9DQC6DJxAnHjDMiPd2RVyB7OKw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-UZv+9bh5FPMBKb1LoAV7JSd9jdttpinC8cuUSIQslzP5EQLLdoLdjV5rwdWacghzsg0S/8DEsC8ltDCY50gpHQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-/+KC1rM7CnATrlz/4y7czPObhd5Aj0B5Va0K7nR9xkybXafKxVtxJtOsJt4CT4geivb91LHFjuKKphTNu2p2Sg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-9NO3rgdT8K04teJayyMzp2/lSy8+aklP3umPzVXyuibhde38RoNeUMojkjaWkWaGCl4MsDQXxp4BBEbaDal3Vg==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-SqVHbBd2Sm5jHFf1Eon+1fcgOp2BCZ3o9dGniDThoAUN8GEhfZb3aEatPIPiYW2xOthfYov62cNJx6zGQ04f4Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-mrTd9gaLPBBsu2Uj9Yb+V+QIynBZE1QPUqo9noi1nGjSwgEeVlWt2K3feLx54EpR2Wr3M8dD3ocbgP1nHqS+dA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-Qd/66/10oStFGXrBlcie6aW9D7q7ek1hnuMdgYxCgX+h9EZRdU+BT/zAf8clcvUii6DMg4GWJ80DEz0/oMmqAQ==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-LfqoGmVLvGdV7Oh2g1Zuz5peBTi1yEv7uPYMNDZM4UhXrWETypn+liPM2EMx0Vg3RZ5omdAe5+zSgsZ88Nkc4Q==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-h44SIpKTuwjhZ8FZNkIbSE/vxk92YSehu/MUui0x5lxOGDe2oKXdNY/GLZtR6Vt6xdft+i2VDlwEdRNJnMYCMQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-TMdAseJSOeJ7SG9KT4BbheJ5D6M3neKjVnkQ348ShP00Dz50Z8TJ4UnO/D3OOUpjCqJCzvLbOlRw+ftk9zm6OA==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-dM0Fen9oFpD3GxYBsJ8ZRw/sB1x0lwHqGsqtFsYDtpmlXvLDTlZqhSV4mzf4iBKas0ziD1K2MqThzTpiXsGWhQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-I8ZKRRVIL+WPpHDcq+qe3/4UN5G8XKr3q23Q89WK/SpkTdsXZ1xPfAY67I3rfMBbijeRzzLoWCRnl1D71ZuGtw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-WvrTcf1PKt2rPDvRl6CVij7bfe2d5Vsm2oQH5e3RGjc4BtQAhVCEzY3FxiEjMKLMNv3J0sGdX86/vML+ZdVmNA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-F/1JORP0sh3lNvMDTSr+w7l3psGspjUzVwqlhgkBIcuXaYIWPqjX1qwch0ajdl5vAtJhIXgyRsO9bEbT1IwtJQ==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-EoV1UcqcM59Jw7ibru/P1Yw74UjVNg4KtW0uGaHmgF7t/kHRqJjnQvaQyu1scekxIWu4W2P6HUlPjvGYUiOhJA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "11.0.0-rc.1.26425.128";
-        hash = "sha512-VV7mhPTeTP7yT7XfIwVe52OAw8W3wiE/MnhLLUg6GQyJgGwuQfPe388c5V2MbR3M4WF2QmMehDnRM+pky7tDlw==";
+        version = "11.0.0-rc.2.26504.105";
+        hash = "sha512-ANKAaaWsA/Nsg3DudjiWorvEGufHn6F3r8glAQ4H2IArcR6zEgYTexaAKN/o409XOHqum7iWMzy4xR9kdtXCcA==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-rc.1";
+  release_11_0 = "11.0.0-rc.2";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-rc.1.26425.128";
+    version = "11.0.0-rc.2.26504.105";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-arm.tar.gz";
-        hash = "sha512-3T/Cz/eZ+nVMBhDAx/VEv6aMhDMjDx1+7Z+VIXHfZzNgR9xrWvjOKg1N0+R0uPa1gt5QJUj8ijZ2feaCQVkHuA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-arm.tar.gz";
+        hash = "sha512-wnYJxAVqoNtOAT8qk3TpW3S2dSD95ciqnIrBjUcquahTYoWEKa8XTi+U3tUxHLMFIRJkqSJkNEjBEM3/BI+xAA==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-arm64.tar.gz";
-        hash = "sha512-C7Ui3Z0p6vtRuDFQzUFzLsM4Y8iZFobWOO73FDO9lOlvtE7UPsyX5f2Goj0HA/q2f/8RImqpwLYSayDlf9mwBA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
+        hash = "sha512-dumAYGoW7cogTNvmgmIgWx5BNI/onZZOqGKj29gtWrAXvbqWvoYlzJG+cfUCvahQ5A29Rv3Y+ND6G/a6GJkRFA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-x64.tar.gz";
-        hash = "sha512-L4sjKj4F18RLEVruWBXKhbKZKhrHMvVwTtRzOAITYppeddIHmRxYIvTxGGXJS2NY0drDZTb09BIq35MXUhYDag==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
+        hash = "sha512-IabiG/64wE0yhKOooRhP9I/k8flcn7MgNrbmErRSnx1d+ndlBlck5dm/BZl531q405M4PPZFe3O80afpG9oqwQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-musl-arm.tar.gz";
-        hash = "sha512-VFPW2DT78BSIXjSuuisEOIpvkX9+0UipVKQZv9+7klMFbifHoY6tZLR64sYhBmeLtwccUjC7iMSKZ+joKwjQZA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-musl-arm.tar.gz";
+        hash = "sha512-1ZQOJvo8zQKDqDKCEs41hzCfwEm4ImJNRCdk8tROGmhY2OvfL2M4PYVvStEaccvrHjO7l37Ee1HBuHLfkOb2Yg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-musl-arm64.tar.gz";
-        hash = "sha512-LzIuQXl/VoZnnk5x1Av7eTfvtGwDaLukp8JjVle1RM/hjEm3VybT0vsQ9uv0XNx5SAhGj+fTmbNEPzYR+E+cTA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-musl-arm64.tar.gz";
+        hash = "sha512-QMH9/4vIj9Sd+YFkfv+/s7Zuc3WzUP7QKjIRK+2VoO+0Hf+pMq07QdAI/ocGsDxLnsI85UaRhyNLPVHPi5Yy8Q==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-linux-musl-x64.tar.gz";
-        hash = "sha512-uu0Jzt90jQkR0UxTCZynsyPLe0o549ShGD3MoR5wmrfp+O7p+AnIAfaE0JrIn3aGA1jpy8P7jnUWiq8WhsciEA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-musl-x64.tar.gz";
+        hash = "sha512-mKSSJGQKAW09ja9K42Uc43MWBDfS0sfgheTRo6ugbQikUir7NT7BQjJ5OzDF9gsxOv1OYV+IBdgQwxUXKFl4DQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-osx-arm64.tar.gz";
-        hash = "sha512-3r5JdumFia1N4xv9GKde9lkieIPEvXqh86+6eSnPnZNsmwRT5ze1R/lQefk3L2dEzhXHY7P+DjcgevqUhpFv5Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
+        hash = "sha512-5S6huMkQOxP+uiX6AWb+H9p5a7c5D3ZLidqaJLobqToam1XpXf6IwDjIP08T/37E4Pyrv3tTbi5JKNMEpyKJfg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-osx-x64.tar.gz";
-        hash = "sha512-MonPxwAQzl9uOfWDnfvFyTejNPirufY5Xs9fSXaTPTw3F2traZqEhm6Zs9Ne3iLRNYOU9dDpYX1+BpFoiY4tnA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
+        hash = "sha512-cHdPFVSLALT9TWfZwF2HClHYVkfBz61KtEELbZ89MdRV2py6QSu38Y38cb18onRHxDYRZV3bIeShPUONhEXK6w==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-win-arm64.tar.gz";
-        hash = "sha512-5duFHnLf9ycC/6i2fUylAUXXRY5iRCCTML2udijuzhSkrAmqXBhFbbsYmebxzjSusdZ7I8OnaDVpXEAVZrom5g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-win-arm64.tar.gz";
+        hash = "sha512-SACVtpmlD2GVq3cJNegUt5mWHn6M+HjX6tKGv8IISI8I0opS45ejYlTiXQwEGEhZ+FGZ3SNJdVymzIk1XmQpPg==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-win-x64.tar.gz";
-        hash = "sha512-mITHJtmep/lid8nGPlNTiW7TovQZyBhrJuI+2ztGoQCDt1ZvyNEWdUuKHXBJMhrY0Yja68jc8vGXETNzQD7GJA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-win-x64.tar.gz";
+        hash = "sha512-QMrQTmc8Cff6HLKylql3/phW0EpHjw7O8MjoxqKnsv97RdtYE1bRGGoUeFSDYR0J6QZmzrq3UKHJewSEnKo6iw==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.1.26425.128/aspnetcore-runtime-11.0.0-rc.1.26425.128-win-x86.tar.gz";
-        hash = "sha512-TdVPPdoWD+ZPFkcU4trRct89rnRUNndziuuubD/IIXxept6Cq+PUGVXUwiORH5cTXPZdAP9MVUORkMtiwg4FdA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-win-x86.tar.gz";
+        hash = "sha512-bV7M0ED2Uilb62VMIrUjUM7qhHfInJd4+u5WUtkLLmxVsh1WkcJcix39RioysWSrhaYNeM4HQ6Tpn/QJl1S8TQ==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-rc.1.26425.128";
+    version = "11.0.0-rc.2.26504.105";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-arm.tar.gz";
-        hash = "sha512-e8CYPk+r+g44RKZ4dcQlp5ZPkFC8o95rmy36J3F9efdDQPBbLpbY3tuuXuRejcVxPR0XZE7SgDSO8qsTuZaxaQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-arm.tar.gz";
+        hash = "sha512-90wVMyo68I1CQomG0atgUPc/AanQmuJB11dc8RwoK7crz+ZX+cjfWo1v7yrHLD0EWUrIZGOZLqQbLUB51PS7hg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-arm64.tar.gz";
-        hash = "sha512-8eYqlLO5qRGDPjXMyOJGADLi3xyTbSJ5ljDjL2EynBsbuQt87d59N/7z1cLR5ZxWI7Kx9u4cEbFcS2jgoFnGpw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
+        hash = "sha512-5xy/yQLxZZjZ4cV/XUI5qAPdri0IZ/D59dped1kDiLG7JBTVhuzmUC6Lf9G75iVwwJAXOUjnGj9nfNlwpX+hQw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-x64.tar.gz";
-        hash = "sha512-z9N+dT2RWDyoumWHjyeJTPTijDkPS9DBe+9msAO2fvB31O0hIsX75ut9L57wajj3pjwtoxHzWRlEbRZj1x/h7A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
+        hash = "sha512-WduIE0/dkBL8bEP0AYGJ0z8/88yHFyL4piBddfEU8tn1vHFgU2GIjKD3SRGs4G+X+bQZ7rMW1SC+DCQQMSM5IA==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-musl-arm.tar.gz";
-        hash = "sha512-vwN1aZPLUgaEpZcQUjX45BFcju6NONVQnlBSkIO1KwMa7FwYE81B7ruZkeZe8zsO48ilGkMFcCcENADZONu7Nw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-musl-arm.tar.gz";
+        hash = "sha512-a2E++zGmSXAI57HCjeFkg4eHWTJRyW5/mYB1qluyHGf9bySZf2550LKZx2VjsxajUTNpN/gLBx1EBroHNNbI1Q==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-musl-arm64.tar.gz";
-        hash = "sha512-8hMJABdSSEyZWIp2t+KTkUfw0YP7EXPDIv+UBcLLZLzYE0pabqxTYfOZqq2EHt82YFTlevJVjaEVauUyheVNoA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-musl-arm64.tar.gz";
+        hash = "sha512-nj3g1xRP9bzct79lHMt4HcpuwIp4aLTZQZZ8unTmbEyyes+pnqMzJaC5YaVSf7m5bOTyw1AeJ6JyubfqCUBPPA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-linux-musl-x64.tar.gz";
-        hash = "sha512-dvY4mlKCFVoLLobl3ZRF28gQewkCkfEthb5NnUwUfVraN/aH9PjvZ/WkBDLDrf7Y8Y9TcjqAciTTHIyJY+QCZA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-musl-x64.tar.gz";
+        hash = "sha512-E01wbUVCQ9z+A6li8r6raNWPPq8W5ft/tIXE+RJZaC5crFhaNe9DiuFnWPLCbZgJGDYO8pcHC9RRtfbjAzAUJg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-osx-arm64.tar.gz";
-        hash = "sha512-Zf+rCX1uNigC/h07NAoiFXAzuGNaadp1wqpl+g/KngI8sRfgjUPS+2oP2g9wr+eHQSSb53eP80xPuuW8fJYL4w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
+        hash = "sha512-5Qd6lrPk4NlBn1il1ju5bodKFDpzEPbjLP/wNMJHF4uMMjbqpZSY/+3SLz/R4wPRgoCvpj9VGLMOwNhz+0F0uQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-osx-x64.tar.gz";
-        hash = "sha512-IFg9dzZGQs1xsldeoIcxqlivzztZeaan1uQ0vh3daVZSFEj7JZs1cBVu9vrnksyTX269NdYjmsLjEPsDDqWqWQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
+        hash = "sha512-IE3iFZufRFwQwwFQrgompmfvihyyvMl8UvCo+ZDi7fJ9SCngCOFD6xlD1Afthbq7oT3b/FEZqik+O9zpC+hKfg==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-win-arm64.tar.gz";
-        hash = "sha512-4de7+NX51dqwqpVUSpTqKODSsF2DM0gUWu1Zjso8r6yzw8MX+0rLVbomKCsSsbkTE0xKoEaK6stfPE+/nvDN3A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-win-arm64.tar.gz";
+        hash = "sha512-rTz8SWHZaGvs0e8fLM+4fBGTr16mRTWULZPh7RQUuvYcanG1kIlTxjU8EXg4wcuEGBN5zT6OyZpAH1PuDzGj3A==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-win-x64.tar.gz";
-        hash = "sha512-cU/47cGw8P+YMUOeOBiBgswMvCENURkwE5Xr+Atj9JAGLN1MR8LDEahUHvO3d0pzWFXndkm1ezTGaN7tl5FMZg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-win-x64.tar.gz";
+        hash = "sha512-VR599badEb1NM+Qw+F9o6EUId7rZoDuEWjYomxOSSKaCwioyz6D2gRh2xxL2ds92Gh2a1uiXJ9a56JKbJxlA0A==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.1.26425.128/dotnet-runtime-11.0.0-rc.1.26425.128-win-x86.tar.gz";
-        hash = "sha512-WBx3wSgEusxCbUB6hhgHTQNYRRIPmP6NhS4SxKF+FbQZOZ9vR+nEGsexg+T8Y5vI/dXSfCrH+TMY5I9WmFlAbA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-win-x86.tar.gz";
+        hash = "sha512-79kP+j0TpGSOF9ffSIRQRzcNANhVanrK6SVeIZQ9gW1FAK57sKQD6h/3Ir501FqiSrmmoKBGE+uu1zAg9vLNAg==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-rc.1.26425.128";
+    version = "11.0.100-rc.2.26504.105";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-arm.tar.gz";
-        hash = "sha512-8H7PbX/3CgmkEPZ2+VKL/T3e8bb/96f4od1IgxUOymsnsoJQv9JNTGHZCdU3/Td3drS80W6WWJDxD6GXilqBnQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-arm.tar.gz";
+        hash = "sha512-/G6rpb1sJwSWvWEaalyl6/6xev21T3bjDzixDaG2Xoh+8RIX/J1PUWuBXbNryIHt212dhovcxknBx6zcSyuddw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-arm64.tar.gz";
-        hash = "sha512-WePIwZN/EiGfQ3oF/65v661+iBVerIPCvJe9tZCnCSnf3QtYWJjgI804g/9Ehlv7jN6enSZdPk8bpJ23cgyV5w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-arm64.tar.gz";
+        hash = "sha512-LrrqJjuUKK8g+X/YtTeeEkjyFAHoNFtSkDh/9d7tqEZkOU2i+exIBFMFbDB+2KToa/Z1IZ6QSm4dBrFWUlqpWA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-x64.tar.gz";
-        hash = "sha512-YIUYV3qrnbM9uS69dPD8m/vMez1HNhn0cxrKLtuoCvbFcaONW+aZSGL8Rnn289E9t2dxL8tvcKdoOXShiCSgzA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-x64.tar.gz";
+        hash = "sha512-VOlGMzkzfO9o9FXpfa2sCp4bSUFqOxVQS1dxRLJK5LTu1Oe6O6xQdlC2Ht9wTpd7RifTgE9MJojMW9abTy7s3Q==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-musl-arm.tar.gz";
-        hash = "sha512-nd6vaHmUWF+33ksDf3nR0LyYqDEzIkyBmj4V+1cxQIX3K+vmXCtnx0o6bSxoW9fJitnKmcUNOTfQRyfwJ29wFA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-musl-arm.tar.gz";
+        hash = "sha512-fKgF58jBqDwMDu0pqQVh9REv2lG08SJPUB6hF/HVJy8/jih0dgj+j5MS4bOtMS1xWVQxTcZR4ILfOnlLqtYSMg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-musl-arm64.tar.gz";
-        hash = "sha512-DesEJvCm5OhG6z+Uy8Iuvm+tzuLMTwK9NVrOGMOYs6Uo1EDjqLzzRWyLqGwEmZPx3OsgHQcg2y9utBaY1JrccQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-musl-arm64.tar.gz";
+        hash = "sha512-UFSAb0lsMzhiGiopyfOwYdkwq5vK27DJMzRYgJJxG2rTah/CMJweiOvwHDmPgBTsDaLt+BWNO3d2ZW9gtfrcSw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-linux-musl-x64.tar.gz";
-        hash = "sha512-UHqA6CBrG4nmL1nbnAP4IZLVtGfycuWW9TvTMr84rt/MeyVn540VNZY9dpAuX5jX/VdZr2augIMVT6c6QV4jaQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-musl-x64.tar.gz";
+        hash = "sha512-o6lW5E9fm3vg1UeqvK6rSSgxoGqu5c+xWVIIShI/6pVgNkkB/ZRby062XqYlE2hlLnYzZSC7mIrp2k/+DkpRjA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-osx-arm64.tar.gz";
-        hash = "sha512-lptvOKDr6FPdYy3J7wfdBpDMlr/lHWN50J16QF9HFgKrXl4JxQX5N4Nvqe6XF6CAeoyChZnIeGVSj9lSyMaViw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-arm64.tar.gz";
+        hash = "sha512-bnRzWfLXJGKmLwItwtbzc8zfhLO9wR8RCxeXuEatE9M85yvoo+GeUN2z+j7vyMlOZdY8CwPuGH+i3BgynRp92w==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-osx-x64.tar.gz";
-        hash = "sha512-nah3CxK9t4ww5w/p4wqHR6Br6zqO+bTbRSlXcW7v0HRtb8CE5lBrvX6ioeiJ9mYtuFeNt+yrslQodHYC4NB0Gw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-x64.tar.gz";
+        hash = "sha512-VVKxeHM8BqReKT7iYaMlbc04xaUwKR1Pn3Lj7Kv+DEhMyvKzvA9sexeAQj0z4TTgSLhm4iPbcaetTwx7KpV2EA==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-win-arm64.tar.gz";
-        hash = "sha512-/FeY9EpfmF2v9omfD7QMj59tCvCqfp0AlNTJPJGcdg29gpcVNqiiCM3PesHUOGji97ZBaY2xeElX7+idoSH6ww==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-win-arm64.tar.gz";
+        hash = "sha512-37/M12KZu9QmDoPSoF+JRifPxEg597LRHBYON5MMgy2IlmfAxW/PxBDINgG+Jx7p2baOva3JkXmK2hknWb7iog==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-win-x64.tar.gz";
-        hash = "sha512-ZJovp5sliKOgxZqeoFToAPzbd6/kfmqbYLIsUisR5L7xmSQj6lmtDVSZtQn0pXUqpp35ZMNrmn47z/0qB0g2HQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-win-x64.tar.gz";
+        hash = "sha512-gJlvuCHe2Y7AQ56ozsnfjZocj8OMpJqCjKUKz8NCrIzS9BLxFqZk9fKF+gYRi0YjW8NM4DS+MRKlajuuBAbOBg==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.1.26425.128/dotnet-sdk-11.0.100-rc.1.26425.128-win-x86.tar.gz";
-        hash = "sha512-tCfMf3qEKCYu8J7sOHpHJmVOAQ0lQ/PIbr0X4zDO/376jQtdhuXTdEfBDbARB5hRDZwMK5K3sGwpvrVjBYtkAg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-win-x86.tar.gz";
+        hash = "sha512-A4pYC++f4Xfkr+uTOUxBySQ764EHnE5ivuEWSjCRagX4tefPViYKIc05lGGVFntfDYpJLJ7T1yw34Ohei5ZNQw==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
