From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dotnetCorePackages.sdk_11_0: 11.0.100-preview.5.26302.115 -> 11.0.100-preview.6.26359.118
Date: Mon, 20 Jul 2026 18:46:00 +0000
Message-ID: <543938.patch.d1324d3cab59@nixpkgs.nixlore.dev>
In-Reply-To: <543938@nixpkgs.nixlore.dev>
References: <543938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543938/commits/d1324d3cab590ff54f49860edf9b75a89e083703
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a69ca4855a0612a1e6739043a2420efa7ad7f2e3)
---
 .../compilers/dotnet/11.0/deps.json           |  51 +-
 .../compilers/dotnet/11.0/release-info.json   |   6 +-
 .../compilers/dotnet/11.0/release.json        |  14 +-
 .../compilers/dotnet/11.0/releases.nix        | 460 +++++++++---------
 .../compilers/dotnet/source/vmr.nix           |   6 -
 5 files changed, 241 insertions(+), 296 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/11.0/deps.json b/pkgs/development/compilers/dotnet/11.0/deps.json
index fd9d4ff7c528..fe51488c7066 100644
--- a/pkgs/development/compilers/dotnet/11.0/deps.json
+++ b/pkgs/development/compilers/dotnet/11.0/deps.json
@@ -1,50 +1 @@
-[
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "fbb753965a4295e2f4540e3e29924acd22570e45ebf64f31602ba05e6b5644f1",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.linux-arm64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  },
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "d75832524f11d1d967cbe8703b6d5a0c75627d5c1c2417c3fc1678e7d537b4b8",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.linux-arm64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  },
-  {
-    "hash": "sha256-Gbd/DjrbLyAQqkpYjId3ZtV0TaDI1mSrj8vRux8PMfM=",
-    "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.linux-x64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  },
-  {
-    "hash": "sha256-MlgBlhpxvH2sa1+7e3KBkZAi49K01F03TodIaSYSoW0=",
-    "pname": "runtime.linux-x64.Microsoft.NETCore.ILDAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.linux-x64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  },
-  {
-    "pname": "runtime.osx-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "2cc49ef0d83e7421172cb4ffce6d1d99a0e3f3ae78dd92cb3a2213c384050277",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.osx-arm64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  },
-  {
-    "pname": "runtime.osx-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "634586b4f35536da5b85517ba6f52021b910ffae2bb3a7a7af6106ce0aaaf777",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.osx-arm64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  },
-  {
-    "pname": "runtime.osx-x64.Microsoft.NETCore.ILAsm",
-    "sha256": "0b5d16ef4aa06aa509214e8d7fead36fe4aba4e9e39998b2afeac1e227843f86",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.osx-x64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  },
-  {
-    "pname": "runtime.osx-x64.Microsoft.NETCore.ILDAsm",
-    "sha256": "963cc88a210ac1eb8bc0d109c0701b54d8199dac6ee4669774a108531248ae56",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.osx-x64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
-    "version": "11.0.0-preview.5.26227.104"
-  }
-]
+[]
diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
index 364e0ebfd0d2..82868ddedfe0 100644
--- a/pkgs/development/compilers/dotnet/11.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/11.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-naM2GWECWn03MCypuY+P9NC1kdmCCi8vgvGD9ckLlRs=",
-  "artifactsUrl": "https://ci.dot.net/public/source-build/Private.SourceBuilt.Artifacts.11.0.100-preview.5.26227.104.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-njjwLoRJv1AGHQCkRtD58KyvNSLQJdHxudtkfFP21VM="
+  "tarballHash": "sha256-XO+5UW8qd/6yucbUjwVodBA2i4I+meT9fPlVFEa18h0=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.11.0.100-preview.5.26302.115.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-ClEGIHAdUPdK3YGi8U87EzL9c48imMsjQTdk61lkfJg="
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
index da3be28e748f..c33aaf0c6119 100644
--- a/pkgs/development/compilers/dotnet/11.0/release.json
+++ b/pkgs/development/compilers/dotnet/11.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "11.0.0-preview.5",
+  "release": "11.0.0-preview.6",
   "channel": "11.0",
-  "tag": "v11.0.100-preview.5.26302.115",
-  "sdkVersion": "11.0.100-preview.5.26302.115",
-  "runtimeVersion": "11.0.0-preview.5.26302.115",
-  "aspNetCoreVersion": "11.0.0-preview.5.26302.115",
+  "tag": "v11.0.100-preview.6.26359.118",
+  "sdkVersion": "11.0.100-preview.6.26359.118",
+  "runtimeVersion": "11.0.0-preview.6.26359.118",
+  "aspNetCoreVersion": "11.0.0-preview.6.26359.118",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "f7b4c5716faaee8fb8a289aed29118cad955c45f",
-  "officialBuildId": "20260602.15"
+  "sourceVersion": "ba53d0ed335bed4ab7bfd01988c8e3953ee5ffbe",
+  "officialBuildId": "20260709.18"
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
index f526b2ead21e..9205a80946c0 100644
--- a/pkgs/development/compilers/dotnet/11.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/11.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "11.0.0-preview.5.26302.115";
-      hash = "sha512-LkRNU1kmkd6i1FNom4LfNnYhW08c898zFi3orZq8YDXLs4XXXChu+7GMWpB3tq4MKSOaPia7Li6QY12NhhS+ag==";
+      version = "11.0.0-preview.6.26359.118";
+      hash = "sha512-dFwTN/6WUadwxP7F5FtHcr0qgJ8s+ueRqalhr4MFPrlPlilLIa4Z9h8au6wcIUmuPTQGlKaIjKI70YmzfR/sNw==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "11.0.0-preview.5.26302.115";
-      hash = "sha512-YSSBuR4vqWMxf4IFoRaKKjzCJMAd91QX+QEOSDxcA7wP+5HMsvxy/T1OxDPG4vpUbm3JeDYMPqGtM3ugnX0JfA==";
+      version = "11.0.0-preview.6.26359.118";
+      hash = "sha512-01WtjkZwDOqPnfw2Vhkt8gqmEss0dRV5qOmU9M1vQA+cvT8zPljADfV9HL4RmWGeKS+rrnc/hQMimCnn2ZVvBQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "11.0.0-preview.5.26302.115";
-      hash = "sha512-KsSEt7ULQEaUMTVt5JclATUwElnlTnm4GUFMHwW62QgmVic14HLPY9q/MozQfD6dOeXNoHTMm9IGs4gzR0b0xg==";
+      version = "11.0.0-preview.6.26359.118";
+      hash = "sha512-R4S1r+/g2Vd4C1ECLFfjWMSDrWAxE3uZ1thXVK2CJYw58RR1GX49wjvXseQU2Ll0pj+lxcwJsaU1JyTI/WOPOg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "11.0.0-preview.5.26302.115";
-      hash = "sha512-16anh5wbcRpV0Dm2nZHURKka5JSL1VjMIlG4xD2NwYfXaI4ZSUknKttRhjH1TE1V70+d/XbwgbAfmCI7GNLK6A==";
+      version = "11.0.0-preview.6.26359.118";
+      hash = "sha512-0K5AWYhlCIo5lbk+k48Uau+hyd0qqfss6G2TKlj3hHo5sazrIVrS68Yrwvp7rk1VUHgR1bVq0arOrND6bcitxA==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "11.0.0-preview.5.26302.115";
-      hash = "sha512-m/2/rJ+WvjDz6HkvZ68YnM0dyPJxlZ6uQ633a8hZE2e8zJB3xmDPcqLNmXFSfJ5xxLp9auDJM/t50OTxaJvAeA==";
+      version = "11.0.0-preview.6.26359.118";
+      hash = "sha512-Gmt0EwMKaHgrrqxnwW+swwi8685MQ/tNvGunpFwv0H3ITadoMmJUFLpyszuTTE60bXNzCVuZFeBJLDKVEB0NgA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-preview.5.26302.115";
-      hash = "sha512-QhvtL8dNIZ8AdqPaAtu/nKWSYIK+6H9A4/W1Ga5kw9T8qx7I+DtGfeNZtFBqos7m1Lub3s0k6Wrg/ZwV05sRaQ==";
+      version = "11.0.0-preview.6.26359.118";
+      hash = "sha512-B5Y8ygE5httUWnVlWEi9xuJ6cs71685MADt6RAsHEtqIpBdXf+xGUEFa2gBZNw2nELcT9DBk49Nur59EfwqMAA==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-dcsOs6D/588d9HAjKTyuQ0Fh73Za+NhstgALb9gT2Jw1xMK8Di74NzEp7tA10oEEMnI/UpoH9yxY/jLGw4+BCg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-+u7qYZ+7Q8La+067O1yn/rdTqLHMoWulLIrh2OitueTda6fnMaUBxr5GlkPkYq+79tZEb4N6n8zopMaVppv2tg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-QN3pGDNWhfBszzDgoXtYiN2hvr6+/Orjdm9xcurMMSdqXkopIhFLYxMpfQYUZfh9wlP1YvNpahAMICTbu5HmvQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-cSG1btngs34itEXMyyDiYKlHb0J4rbvQhZlZ/IgLNUKBUaPceffyTdoUqjE6GWYrsEtHa/aE9V0IVekd72QXIw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-fAV0nf7UM1PEDkt17gk8x7Wkn6PekhbFWHL0RM0HyHFU9dkttI7X5jk0eOLtFWnSuJ6J3Bnw3eRicea/BH0rUQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-I2JKKTGSz9bPqMJHUv+uUe7GTxvnLazVfVIjAuAVukqsU7t+xqPrx1eUVU20u86BnZdfY598uQPSUbBoYTCDIA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-T7uv0WCDDV/TbgoXAGs7ISO8C4XY1W4UUVQHeafncwWYS3UXI45sDQJ1CtTH9iu6dip3laTQP7ulTse4I2hbWQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-mrIfT7taDEhckyX8l3cQ/8mf6ZegfNalRVKrDEbPBpRUmL13NliOqJp/iRZ0BnykLnwiZ8QyfLT3ewns8kksEA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-M0AMDxwNGXl56MCQJcz+AYlCffC/n5TuFkePhJ6Ku1v4JMQZi6FHPEcOYCbCLiiopPRFurWLYTgViivb9FJaHA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-XKOCSIb98OQ9JNzA37ns6mwx9KVFWvMykpyvOqlTKIBPR4m81RWZlpIn9rhCJJCm94FeaRE0m6Ecov/5Kq0duw==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-JrNbcJtQxqX61ymadWhFiifKJjzaHJmkCLZxGSXvn0nSLYHlQvoQ0U/s/oQJVZkj7mvCGEu5dMt7aYGrIxW4Xw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-yD2u7QnV4wff9hEA0AdWoSL0qkxs8sWkd7HA2h8lDS0xW4FNb5oj4a/Pk9MwwkRMjHrEUtwFL7ZpnXLC096HSw==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-OQo8B4KDnpOti5f6gPve358oJ8t2vJu6nvuaMfQKAel3xN+Iw3qq7YTpxQR94H4wU24UjzAQUMZYNcnTTifoyQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-SzAMIzBsq0/ouHi+81P5d1KfETq9p9juOMNos363xAQLtLTzAUvn2QhTrJwvmx9eolAOYIn2edXHWYF0cy3tAQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-WtcOQwXszVhXI3T6QBtNzUJXCFPxA3vVrdpoCwteuFnPBtJpB0+o7EwJ9qnqBH1lJ5HumjGMHPaQFX9a7XL6Lg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-V5jbaeYMf8ZVDuPOKgBDMoxbvBXYAb0onNaWQfPytL3hkeVXwLF3UU6kpZUWBVkdxVk5DD8p5ur3PwQabGc6CQ==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-vjdFZLJMKJCH8sowcrHuhzctfoFECZVy/R+A6tL6O8vRwCAu0mOU9TU5vlNORsz4PP0gdlY8/DySILLUGZPSGg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-h9yEU2Ox8A7N1i2+JmrgES4iW6Rp3X8YEpjecpHJEbywlcSXPxtaj9pqh99B7zuTIDPT2AjVX/8HiasbCBA4CQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-hfRqLXy/WiqYsBZ93E1oqKB2WQHbntY1ldMf15nEpVCQGNHcVtcQj16VEwBZioBKkiudBlOHenkHIAVLXLFGpA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-0qUlJwrnxbf9kxW3Wcn5YsOlnl7a56kMJ7NXVKRIc0yI+0QWQ0s8w9Ig819MJWUdAU/zL4b/D8v4XaRKZ9Ml4g==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-vxS7OGgyQqbhg2UMM7+SeonVfbciQVO7lwZDjhXEFWs4dp17gR/qtMUFSaZ25Pxp0jEcjrv36fKuHUuwsF/yJQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-2D/A4vi4A6Ta2TImdii/FfZ+cbZSP9UEp3os3w6o6Xcg465hL1Dsbx84oYpnY9Uv1rmdS6OOP99YkJ+SFnC2/A==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-7Qvf/Oi7eidbLPTaFPZ9QxG3uFylfwrg5IBj2f2IdqWMcLZTMu4yV/VwFuvm8SYcQ3vCvjgtyq84GB+ZPsBQ0g==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-rySJl4yhQeHPThLjnAQZ74kB/9VvzMXrTnTb1WDDI5K6MoKDWUbQwYYG5RcDfznMnPEFEaxtJpD1C5ePqS9DSw==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-E0cyuRwIE/c9NAvye3jEE/6zX99AhRnVI3Rfo2ESP26bLEtk5+rcFj5ExQ0dM9XWxfVmJZadi5iUWfu28z4KqA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-xTY6ZHgx/10Vw/qfXk/wd5Pbrh0LSaszrGCcwHNCoxDx10JRBs0sSU/652/CJiz9j9Wkfse9tfFbsRMoX6d+4Q==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-arbobGEm7VrH9NcSsBEYrlBBLjU6DWwj7eRJZ+R555uhhQLl2QFMvC2Ml+ZHAZEhGikiZDsnAQv+lBE0OZS2JQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-IqSlMjvUVbFj5DxRkVI/7yILt2QC4MS6wWIkGtaG6Ovfd/++pR7Jo3Ts8UYrXcexqo22mzPCD0IFvtVrhvYy8g==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-Xr+z+RxQsWtjMzXbDPKVugBOUzLjMBI5oBR4by7og5A9Cq1AMbdyLRwBZbDaNq/MCyJoY5Udt6I3ysd6xtysWA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-JxnTOZFWOzF/71Ah3sRPo1KdOGLcow73aKROaWyKHIeprLCtjCBUG/s9tAqPI9qhl4fO98nyl14G/U2bMVv8WA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-i0ez+ApppwM+d7Uivo8qrsM9yEuAeqY5LkzSGObQ1JlkTKpt4CUAurJ4tDXaC9sh1NvCSFaHihn5H3sMrnWdYQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-O7JBnSXTUXzpQqRQ9mZSZM9qPOw2EqzrK9OiqkFJjwgZ3OsXJLD5ze5N1I9pz4/dmMDmzkxJDDzrriPTJF4hEg==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-65dRr1sz42wZhAZq2/ksspndEiefcWlh+52ofZgjnsaBPOWmN1JaiNsqTqDOT+UxqErGdD902TNUxYIs0kvNKA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-8vdE2EPCohoCaPPWq7R+GfoFib03Q/BRUDFrGFTu5gf93gvdcKcKgs4qsvpM+PGcxB5QAyAF9VRuD4eZrD8dLQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-kZdCpYdvpTNFdaTjWCz5Lk1GIX3l7xR95MSJXsPiHvqXz1lo9EIo38hft/+dtXnmVa8SFeeEOAV3Y6fkY9IIzg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-Q4+rexwN1dG7dJn3u7FqrImRqYtOS63p/fCP9e9wGosyLppDXEuEUzltbUs2S4wgyy3JB7V3jGOxaVIdv5a2hQ==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-kAOGTUlXJ1BYYjk6Sa7t/5u7NCT73BRFQIXPqZu2Cf4xoHmFJWwDa3XUqDotk/HiIAeUBevEeFb7n1L1rAN79Q==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-ZeGIx1FuAcP0DSJSpA7MlqYOycu1oRWZbFw4XVO52IaKTZBPHTNe2oD53dMDcGy9B4bPEYISh0IsJsHZKg33bw==";
       })
     ];
   };
@@ -165,452 +165,452 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-47xQznxIkU+o7NTX7mrMBeHKx1PX0M0zaGaA6nMAMWlyMsMupblv549gr0ar177OuREAIFbiAZ12f/PicbSihw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-SJyOke0VEzDr+23Ji7h9WXJLRWmGFzzbTj8lkzu76hnez7SVIm7lpS7fXZvgyI4lg9RlWKEFTg8A0btlXPAJAg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-XxClKbq2h9n0o2pnLI2pbcMWmHbYfml7hFNdYnjFxZEiSEm9MTMqRU8ECX48tHkG1Dzg/cQ/PWKorzoc+/ZCfg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-2zrygwdsbrvPuXYo0+G3dNWtfDJwcLFC13YNSKhBxuVLEa9ByXCGN6Sj1oxRTN0o2UO+vNyrTFVARYgL9jeUQg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-UU81g4YFW2Q6MLv4DXFV0C1zhAc1cqttqAtFGvFvtZKwlYYw4SZ2VKdOp8ySPHvNOUGUMqDEFa3XRl6dXew6RA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-gmSRYVhh6xcXADj/K382C6QC3ZFbQtXf6c4P515y2g2qM9gJt3VvYUnNGi81+GdcibyatrQwBLLykWIj0828DA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-niEn2TTTgyK2ubSdGIFkRCmE0Lb0I7jQY9Baxwomyfq/vwyCUZAzY0QoLrEodIBP+O6aBDazREl376hlpJDJww==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-/uRDjVOY34yFzZIKTgXR9zrR5iQ9InlLvcU+6KvHQSETUUaP9YlzDfmjbIznvWsO81HRSHu8TczEundrAY9+xg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-frShD1p4WRxFM4n9Deo56CxxJcRTu4qX1GIQsqdYn+xGZGOV/lNEzYESwD+CklVMVQEmxwGJunguZMDjz0qvUg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-MwcZGnqqMFzF6AM5btHljBLAv03KDe/FW4HJMC+nshVLzGAWzKKqRAIsHQS/RkZL96G+GwvgK6oK8EFloBYQug==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-Dr+Q6HaY17FkgE+d7pUH32Qg9kTwgQxmkOIJtvGPbW5f2YEJo9fympPpuDle6J2Ugc3FXE50Ps8/mtJWKLEA8w==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-+HIgeI6GhAV859fMPmT0ZPFXKV8rwBPMEJeFmKier55NxsB+fQOQHmWQGa5tUXpQp/7l10nn/Ve3oUL9SI8fCA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-Ew9Q+zX9icR30U4YemTwv232VgSIWgOCef9UstQMK0e5DM4MdxtWqms4Tl3zgLGUBJ09ODCsjk08ZuSR3cd4gQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-JsNGNSAHS7ND5J4LgSh++kwCV7gDaXFQ9kr8heq+CDEc9tcW52sZOS5vSVa/jvqf1K+RotI3mn7onFMQHpF7TA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-cY83JPcamX+C63hP3JI7ZC2+zCT4Gl/qBSUb7ORrdkmKaTKwf0B+0OLOqrv8lZBZRJNizE6We98qAny3wmHBKA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-q663wBF9/Hmott6ASqaom76AmQQzqSDJ7Y+1vQ/n1ljEH43LpfBYI0ymyVobKr765GdhkzcGt8QaEDhXHIMu+Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-TNHJdgdKyQKZm5wg08b42hzDLsVDKRXV/gADPUQROtlp8ZQw6qCZixVkWSq9J50XmgN1dX4qU2cIsQzLZ9nQfA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-ORbv4+iJNbmRDbsChjY+5OfYnvgrCZLbD0W0HHr4wvv+hv7lPsTEuIcsSI0jud4K62I8Oh9prb/ukrvBoMENyQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-wzJQfYVF85C3PWtUegOKOe3HVE87LlcX0rN/7y2n/G5iixxC0SmuUij1ea2b9M2au2VuI7lTrOShkMlraUvgXA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-a41lbLSDpl/a9Tu0VK+VOtigzDUIRz9p09B5z5oi0Er3eENPuVNSuT5inaoszlEl4n4r79j4E67eGpux7U+d3A==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-6AFRIb+J354hGOarw6VQ1pnXS+YT0lW4MHKFsOV/GdBQUqbIuv9YLADWMtICNk18kqjzrwOKimG/Dkn14KSiEA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-CfrFZYFGDdIZT6b8zUTbbAg2QSrxOqrFjl/qp5ty+i1pe/waXQHkyNdsAJZ/6y6AK5J4bA2TjU6lxF02rRteQg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-YH6nWs2t/qmUttuKG6vs+AD1Zi9tvbaMtSAspA3LGb1ss1tNkNSX9BZ8GQcHi8yK33L1ErULxujezE+Jlq6F8w==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-t9ccU6hJx6FrR5Q0AL1A9GqbFPJNdNjlU3Guiz40U3mLOCiYkaKu5BUH4aQf8Z74NpZtILlCfj503zgGv00btg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-kKd/sxnzRZuFFR1a/dmUzJ499/u3LcJL5tZJKMuqPAZ5XZyCoHyscNYvIFL7R8PA2v4DKLI8wZM7Obbe7qMoLQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-3b5vei6Onmx3Ne1dX58eAJxr5IvJdZ1Zi1uqq3agpIWfHXWrNreIomE0Jn0YedDU0XdGR2vHY62ZbJ6gONNC9w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-QPDQRCpjJCpYLzndx+9MzWEYHxQm2ZB6CQOb6LO+//bOKgMg7SuAUiGdl5xyhuX/Luq+UeleFLvyetc6aFcqdw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-blKKixiAQmto6PltSKu2ymkzVjBYP5QitPL/C4l8UXg5Hn+pC5/DpM2wzSoU4Ws4Adrc8kGCIopW3hbYmrcJJg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-b5Npf6yAU6RHtAlY4voHkqaCsrDHifFpca359TA2Y79aYZmblPZwR24XQreurUsQi0Avy93ovXwdEk60C5ZSdg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-7ZQ5g8rfiFqASH4XJOAXD+N+5hNcfV5ZIuUXibqmHHh4VC0GujvtbDZEZSds/c2c3v5rDMY7lUyfCKWni5twPw==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-842ypnFU2jDI+5E4jc5fE7Nocleh27X7POVOW8NVAGJFxHZPIkaRmyOV1bc7Pjb29fxeXvBDSlVYjRMvQFB4qw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-4tSf0hFw6uw9i/psEgjQTKHgxGMGF2RPobteOX/K4oCDL5mhPTfutyPgjC7FgrQy0EkzOeH1Trql2ScAyrKc1A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-/QJQLd+YM0whp6moD75Ka6YKbmq3o78xU2d3jfGoyKOqfNvlxoyQPqWIoXonhm5JwxBvaYJgNOsaM64JXeytpg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-JN7HkpEUsJhuerjRH+9KYhQ5EkvUE2uYQ6Q9791RVQM4MxY6WSBc6QJSlBokABePvIpot6KV77b35fBOlbn2Fw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-F7A1NW1qoZbAjDZXvEzP8zWUPpIAu4+Pq+5p7cyP5QpRj1vc9nc1N3tRlrUQF7QnwiIxzLWEl8IXycmvGrt3XQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-uj+RZ4dRWBeEpuoTL1l8rmbVjD0mf+IVXZnfQZ2Gd6AZC0pfMlsz1l99Obh1lpYRvhqwzacuSNOhh1eyNu1h8Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-7XlpOW9w8z5uJDlydfXWXSfCpbd3QDxYU6fqGbjPHIOWlD+xM5k8NW7NSIQhrMt1yERK0lFynn1euaigmYOBhQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-1ZySy3R4aDB7a/WEJiWoRLM9rJD6nGR4oBw5Z13QPeQiEJUi8+RLKa3NzKF0gOxQ1kfKIqi7CthNK2TUChYTHQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-CMCcK/N4kq3KH5k/XeVzk6Hp38WvTFtKo6/pxmbihbOz2GiWe5jxAgHqsT5GC31nd83nFKUNyFIERFuMs0ZvXw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-SG+iKTlMhL21oWeo+9OsbkJax/+Ay8DEYnQ/z4xWcPb5uWrn5IpiP670fg9y44kujNPaemGI2IVx173M6mLXCQ==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-kfOT+cK+Bn/NI3gg2n6osjWCzyANfbkqSty2jqjPRE2nwvAi2qECZwPEIwQzORVZpUZwPALiI+J2me2Ka+EIWg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-jUOygO0DnaGbwvooR5W5YFdFYYfOM+AyK76c3wfRvk3+wszAJmU/LhglDc6v282JZzhETY/+iSTcbRFzCbG5/A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-BlinsBWGXyaf/N96derK9RJ2qeu4F/GdNlpOc+csxMAzYKPXLbiXI3gIPQH/Rx6u7JDGzqIySCuorySTSLA4Cg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-fIVmUOQ9IDzhFLQ2S4iacjEZYjhhAJcznZJN8uyXGkRACIn91YhX17Ftmh7SNN6xViXVzFkJesYlBz3GvFi+IQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-pT9M9Dfi5ZMUkfw/dLvJKgpFljvC/HJt6t/tsK9PCpZNaTYJ2IAVW3lZeZjC1GCmgYC1yljsfRwgrykGk72Gmw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-wBsp+j0/cyuQnp4nnFkzyYmnhIBK6eGyrn3TGDiAzgvZXP4qmOJa6mPCedyz/1kj0MjyZLDrlkEzDgdewg/4vQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-l2WkyuvhPAOycC03QAxY1LiLuPXQ0+AXDFaIdqyaXCB3JZ3T6+0v2Tk339zMj+xesvrK/IALrusTusCI8hbVEA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-gVtL8UlQu72u7YqALJoms1jsstjF74CW5fIiV+clrm/TsD2lq/iXXqJjxpwPk4/XL8PH6hYSNRBbvsHGgNwa/A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-+o5ZCDbyvrFCF9XQGFMMEXtFZszAsggpq1l26+OKt9k4A4Js0dORW0MEs23aBx+yWCbADTM0df1e3qGuIY53jg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-OWEwwZBeO8N1dgtdKnTc3On1q+4zQ52dEv7l/dUzR3qJ8zTqCNkKrDVGHrWwSEaQGHdTO8sG+uy9hIUoosdL0w==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-juedEPxXqrLoppfMScKFHG9YAm9R1ieCtIndfXXqfi4qdSNGaeh9jRh4cGeCyDTfZmQfZqcOLB3RfYQzVSOCNA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-jTJnZPcTLX1D2qe+8jjnxuESEeYM7agzE5y6MHpVwT0hPtDZihxVQaQ/g2GKcv6YwAIPiCMtzimXHoBBkmwqig==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-NwLRLw0JQYLsk4oCdb2vg7mwP4VETZZ1nlPqHkLWTweJc6ARaGsVQLFq/HVyY6T53+VgjcQhsL8T4af5CSAyQw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-ZXLPu4jq332LWbu5+iTFqxsTcMjnmipSqi7jq2VOTrZ+WjRoyRELhKizw05gU5l+4ekM/nWN2Lcyg3yNLL1N9A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-dhiwitI6LdiQzgT6Pvw8xPqWKvBntOlO3pdegptEUnvuRvZ1U6ozMjfqYhFouHPHI4TGvjrEfXI9EW0VL4KQbA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-aCNjHJbS0A6VUGuDJucZ5qBoWbAwwjCt3TFfZFAPqHYma3MiFNqQmyPWpKbFkqtJ8I6Gp0qJz1SJcmTz//+f2Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-6t0FIDuT+z1lN+odmKMz9PUnXewSIu1yTrO58D/fAHLMWYcYJAVkFhckB7XignlJJMO1glX5Cx8e+VeK4KGw+A==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-YP005vToQyssYnj0N73vS487U3XMM4OAnyfFFXeFKO/ABMpCpXkZ8610rep1eoR94xBXlpfcu9GSj09x/AVwYA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-BJegJPSYpQI0aGB9OpiKxNnYXR014Sfet7pH4UTS67wBKm6n7905vZglO2Ywa9mwUSssvYPSX5b5+XqmbL4tcw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-K0mn7ISf0UdAgs+xJwN5/3ANonaA2lyqrl40rpvpQwicO9cWfHlkqtbojGgh367WwDbR5qjoThZk7yexF4aMlQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-7WM98tSzleNfsYOdLvpc2rfGoa84zMBkniev7OZj8ncLtiBoil5Qx94CUJbRxbQFZW8j3SJBSg9s8mOhpHYg1A==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-LwVTHcocVb+i51DLax1UtFIaxqMQugWt6VO9sZjd7RC0wYNZ+SY4vlp8a1UBthoN9FAmrbEZycAhDdFyXwJ8kQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-dDUuS+2sJc9tmVv7N4nNlhVYEOJEWa55UObVQf8WyW4eOZAX45yGbPadUPfHR2TKak4Uc/QX/cgMYlmp4cg9LQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-ooCNhlrQDMdYDv3NZ1tjmzrj89EZgNt1anf5ZW/JxR1IjwLJPx7vNy5W3plU5I44LnPRAbaR2MZiaBykjfhUaQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-gx+7kVwc8ss60jqk/z1t1YEbyCgjejVy+f4CX5uZLbOCYgqTuY2Yhyp+A3kSvlzXT9dYgRGQsR09tmldG16LYg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-7E5CqZeyWSg4CtvqhmFPzZpNuEUG9FiUbrExs/yrKSMzpzzmwevHPjuinWEVoyBsfkVViETVovNW+m2JKydPbQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-1w0TVsCXHYh7F1/gw+kKLtCiIMe4UaqG+z/LHZ/BfbduTdfObvduPrCpVdPVxBX3hqVc+fu6P+HSoE1sFkkyDw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-qVwxFXINhMTz3CCy+aqLCS5HwHzYYhhpAAUNLfLoRuPVYXuHiglykEbSVzI8dz3TTEJiy45XmQg/x7qWYsX5kA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-HzNyLAng3UKdxZQYWRWSl8soP6eEKV/qgsFY1kopm360+a+9o1x4p45DLywWK/VyoIYx1vI/SmwTtJzLD1EhzA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-LLUg4Ou28j9r9wdMuE93nuNM5bdydOtVWjS1uVe8d60SScbsbq5sohPQVnuzr02ZpXTlV8K63C/iYI5WIcMjeA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-CpGRxZBZl/LNFIe11nzjykXJSGIbLWoZGCOn65IC0NhjvfmrTxk+TzfqkeodBNf+kJvqW2hTL1lTreqQbOvKrw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-7tzTmR9dzUyOQcGg0N6cts1r/ZN8uZ7E0a9+X7WwLfZafYN32gMQqeYQ+cA8RelYEM85SwK261czuI+4V+qa7g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-WZidOMO34FwcS7xhA011/0IM18ogz0S0XJ1GYtdCY/MPV2uoOQYYyNQvovG8ZtB53Pj6uJu+kB50MaHQMTeyDw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-iEmReIDThAEOB/0LIRy6zJZuRNdEc+1Jp6ENUZEJGnRjqq9mCaXrYDvmUd02DISzQ3Udp3IhmuMai4RK1x4XRg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-QDozJWDVUn7rVBDvivPwTdFdhxEKNVhJzZaz4HSJyemWznHnn748eBLmix3+oBB2/PCz/IOs65NjNHmxDskEzg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-FqkTFb6T8CiNkPeovvyzTO/zOBQvatukCKPKkyqabrqWSTxa0Y1F5TVQdhSziucrPfQ7FG/EBSGaVhCMaV5TUg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-ShfUL3M0QNa/BmXlibiUWFYcPX3PhZ+Ge3647pCwDVbPk7gcg0DWhTiFoU1+Xk92XATYBQdJu0n4r0B7J6vr5g==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-DxIdcC4eHl3++CvoTBGo7oP+rbaUTrcI8Z7+S0GzTCXirRKQ2tZVZHYSk87ogKrc+Ari7OnozZA5V5grz8m/zw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-ZgyxosAXTjkgsdoHgDbTIiwgQ/7wgsHdIzxKryFRHZfMU40gsCdlpWoRQWPOaRvHhnPpuRxOaQh3PdXBIcp1Bg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-65Id2z7SGWdPtAiaiBB25msJ5jmQ+behkMYbQ7b1nITkkvLfFGCNtmAuEyVJpNPxFRuM9Wyx0JllkuaByy4s/A==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-C7DeoYqRuQHwm//bDKdC4CT7pUStvaKihawt2Or59TANdp52d1fMC+yYOeJQ0mE+6dyJTqHlrBFd1IGl1SanLg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-UgeGWNbYGQfUuy8W/nqSfxfses2w3ZrZurqIX6z+3VY4+5btMEP+Rb1icoQ2VwIBpooZmivOBBMDK6yNdzUH5g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-O3pcp2+maNxlf3VblTTdR2NhgTwt+hzzxkE5tZD6DzH/wldYUsCtkDM3SGYG5Ntjg/erSa8XK5KCg/oDA7QOKg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-5c7bsFUbvIJv2kFS4WTd9inqZxMUjJfWMJQvBI/9sceolnDdjVuHfS2WwT8rz0vHDJaVVRpwXXkFak+eJ6zjOw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-D56CcQ4l+iRDxXiwX1D0+2iZQenG16YWN+hU5BXL7GnGnYHX+5kG4ltMAWoegiGmesuFsthopnTQ5UTmtjlTbQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-9T7sgP9CBeVL9/iZT7EXNroot7iH7ttRwRtRK5fA1IbjZde44/kLs16UJD8XBSkCsCi6e9xjimxDFKpFy5duJA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-pn0AyLXyv24JZTnUA2L7Ccmtb0kI2NxINp5pAWP9VseJ3wL5l5KO2uHOwnqsDs0vt1sb67BvMpXcLXvwkgDAAQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-j4ZWTtwxweCI+Y8YcOWpILna4O7Fws9xugbNoLjQQUjDzOtPphkQfy/SqMewOh1rP/UlvhbOaK/xH70qlw1IRw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-XWbZ6W6b5uMxZc6pDphJhyx/YeweP916btxXq3HMFbPh/XFN5ag47p2KBIv2hKtKggknV74tVUtCcwBFIjm1gQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-0XMWCDhVCyFVtYSQKQcB1ZOYxkNLad3YGgcyALRw8d5DvSy/Pfy6x7isvT+K7ZSl70pJeHqW2XAWqdeUKeZ/gw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-b0NTYEelY4q6cOzChDhPvX1Y9OeqB4WPDzY4HDmz5PhiBK0hYxFFbhSn1UbM8TRXe9inC28C9wSBf8cj7kGLRw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-UexF0shPIj8eCNqRRzDnUYoUTDjMP+UB4te7qasEyebRhNWcJFWQMh3zKDj3+I01vkAHlioVOzecZiYC0tYn5g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-CJ7Ugk1EjhHFGiMSkMv0y1k+GDxUcNG+cC3nT3Lz8Pc1jqajTS2r2uigkFqcAwef45/iUZ4iVEcHbgA8oYYVrw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-oLhuJ4LYLhtjN0IAsQy575jCHCVnkCQCEeAKwbpFtYGeuYi+j3+2Pc+zgeXBTEwF4X6IPHk5VVQoITGgZJz/Ag==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-pVJPfHRe/QYZBI2L7KOjdVaYMVrJITc55/cxxN500Rv9ODM+s4nAm7XITDPmU8Cv/nseJUPG4uIGd/ugD6fN+Q==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-7PsYbP/YHuLMGKmX3efW4dYbh+LS3rSO9u0+HfWPiBxIGZ9oXdCIzd5WDfDYDFTi5FcNa45iEiqX5EAUnDQ/kw==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-c5efK4VIdy5FjfTunql0x3fYzS2iXtVlfKVh2nKbadzJS86LPKs3P7CIv73EJZNR3a7RmYBJ5kUxGmx70zg00w==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-xcN+vXuFafGBgsLUbzZSI+GA8wAy6c1SEzIQ/TixFfkVczhSDPHzQNYkpSPeVPGpVynQ/RkmJHGeOAilNOevig==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-C9Bipbj9a87/5Td+9GpEe/157VzSDtdQ1JdFhkNqmUipnt5lnK9O+UZ2UcAEFDdddb7qKAYkw9TGSs2oBDSbOA==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-CJ5Usxr2G8XfchBjNaE+PaZX8k9Ggmk6moCO3gziEBhvpVzN6ZOgN56qw2FU0kmNrMehazcRXPKifiEwzvxBjg==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-u5nL7y8OqScUX+owhXvpFZOwPerakdd+QRiMutOEx22iIUxZ+PFsrTll3OXK3A6tqujQitO+J0dxrxld1muZhg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-EVTNRFfzop7GS0c5JoPQSFSaKPoZSviBekZ/cidrEL++4+VoJlwXXYQd8FJDsQuA/nm9KmflUSviZ7gXFMYSIA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-tTv6dH8igXDMVf1buSfrr8ws5IMGffSfDf6e9l9xR3VY+a51/MZBYFbYEevNq6+3yyI2emUMP8VzfffHzIAbLg==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-a/WnRgdebHwoMQ5+uGh7Ljd0f1axwEiR353OtWgAs2TFBOHShvXL8GYTf2hlPEeXg8ZGaV7bf0WxRYR64j84xg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-sGq/FIKKrNBrEVPJakDgCAj23WFduqj2jixK2TbjSbv4CyhWZLlPw1m3f0tsM6xL+KshtJ7bO6bWcDPhkxM+NQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-lupO5plNzBSwTPuvQENbe3ZsdN3IVzdTYGE7ojpN/27jugCxhl71DXITiGdOtzaZ2rG/26LOATHPOSPsoE/eGQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-icMaYqi+X84N/PfRDAvk3Ksr6xESB5W+O37UwiKjX4MNKNjOpT+INmw1wePlp7pUeA5o9Naqiu48sFv0zPnXCQ==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-Mv5MV9BIy+vu1e6kRUMG31RUVTr3X8yoQruDqkSpvlwoySFiqWP7U7zLHFC2anvokxz7/OwF3zMMOl3h1wVR2Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "11.0.0-preview.5.26302.115";
-        hash = "sha512-1XJKQNuBjrQO+if0LZ1MRVD1rqRuWJcnWEL4FOCfcgED9pfK8agt+hx2BjfuI0U2oYEVIZUR+og+VhsqlfheDw==";
+        version = "11.0.0-preview.6.26359.118";
+        hash = "sha512-myrBKxO5VMSKsJZG6HKGYnXjhHIBg7aDplX3TiF4JwxH4rfEr/5RH9D00OcQhZnXr8FE9dh9ZfrBuTa4mRvEsA==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-preview.5";
+  release_11_0 = "11.0.0-preview.6";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-preview.5.26302.115";
+    version = "11.0.0-preview.6.26359.118";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-arm.tar.gz";
-        hash = "sha512-xYkLYTLeLMaJ2zBDwc1/nzL+TgSF0zEmw5xjK9T1RB0DN9eP0LQsdQbnphFI4gz6QCi3nTJyNnaMFHpgKVX37g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-linux-arm.tar.gz";
+        hash = "sha512-tVYPiYx64X/Khz/Gw1v7pqksLY1qwHFaPnUr2sIQbgkWCTyWtB6indSdBv6J370wDIlFcKqRT3Qv8w9IMZV1iQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-arm64.tar.gz";
-        hash = "sha512-KytVBb87U7MoAXDwzMBaXrcywnhXw1C2r1dxWr9UQu53sGvzGdbQTlki8VCovlJTr1r073koMDuGWit6MQwzTQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-linux-arm64.tar.gz";
+        hash = "sha512-va1sKKnYNfC5B6tl0u7ZaNs3SpizjSRJxxPSdkIA12qSsHiFS/UuQBEaykyaFQbT7TC4/oNT/6TapLQW7n1iRA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-x64.tar.gz";
-        hash = "sha512-caC4T47bdh6oE1hx5fZHaFdmI0l663Fkky3AaKbpsa+pvLXHY2If2/B9np9rggIzIWDCXSuXtL//PH4zzISNwg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-linux-x64.tar.gz";
+        hash = "sha512-xqRwHaW5ZvD6yOn3uqPmHFotmyNVcQYlMMaL/Myyp9dXof1KNG/+ZAPd7KaKXuTDaGG5c3KBfH1TIhshO4qQYw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-musl-arm.tar.gz";
-        hash = "sha512-ANWpZrcB/qBrIOIyv+0BwWaeJR4Nr/PxUxbAhT8cuzW01MnnoCb92QzOUFZ+/EEzoT2VUFTbxE75a6pOtNkjJg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-linux-musl-arm.tar.gz";
+        hash = "sha512-HBG4VEvT0jlJ+koj5tvk0QiNJhbmcDWrbYbKWv7aGytBjsGuk4PgG3085q3JcJLA657JzZpmO0jXkIjeU9pGJw==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-musl-arm64.tar.gz";
-        hash = "sha512-SP0OfdJ3SwAh2EXcsyumRf5SfXV6seE3PhT5PGljMkzqZ3q+zDzc40ce+aX+Mtqxw6DYZ0yx6Smtus9KjPxmZA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-linux-musl-arm64.tar.gz";
+        hash = "sha512-JZ050J1ZJQ7KuBRwzOkeDeqCvPP6ZJ72fezzrYREXihCUxnc/gTmlxeNePb4y22jDKZUPmmD6QaIa4RaTMCNaw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-musl-x64.tar.gz";
-        hash = "sha512-GuwC36WrjFrKOnO4g9P0IFBLSP46xQQT/d1SGRjLixGQdPWqk+5P9f485ghn8QKlI7kHLnwZggrNH1xGI4Hm1A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-linux-musl-x64.tar.gz";
+        hash = "sha512-bbzrATeKmry9dwTdXP1u3o1YVXQY1s0lF5f/9+IMPRZe3dSDnr3PgguRLx5pHq7hQn9YSdo9y7AHWKomONYyFA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-osx-arm64.tar.gz";
-        hash = "sha512-3AgtDYs8vbWlQy75/6RU6EOmdU9P2zxCe96PXfr5KojHwjVYMwGKA0m25qcfWcCLdQzOtDqhRiYGXxT2EqVW4g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-osx-arm64.tar.gz";
+        hash = "sha512-RSur/NlQOEcT5tozkwtPxQA41dFHTmE1Z5/wmXm8paTjSJbmb2XvZsGSh0w587+ov152/HEEenUEsL3QdyUcfg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-osx-x64.tar.gz";
-        hash = "sha512-R5KG27s8O0+D+NHxOwy3s82Ibi18YoZnKtbCwRquAvZlwHSoo8ltAhf4by5TBIxwrk7FZeuy5dx8RpT1HPY0kQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-osx-x64.tar.gz";
+        hash = "sha512-fdQMsBv1hip5TTJf1j6fF3vEBLHmHOZpd8hS11SunqaJCu0Uq1mIu/O7pmaSyksZ/KmF3kmHL6Kyr9w7G47Y/Q==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-win-arm64.tar.gz";
-        hash = "sha512-0UPyy9B1UKRhHMH+iLFJR8eLkHe2+E5d4CxQVwl6eyjMs9k5+YiXFoU/BVuLum28V9SkNQtFuTz2K4uEaS70kQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-win-arm64.tar.gz";
+        hash = "sha512-CZx7WNNQGdISYvMRqtvXZ5OBDtgWqX9F+GfwfGm+YSl/vtoGyLKlDOmh38K1c5+pBPrkilyEFWhg1waL5sglVg==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-win-x64.tar.gz";
-        hash = "sha512-929R51lUUfTxTTWUUDES96ZbNU/Dmlks03wKeMwJyyMcFX13h1jeO+dJXzLAhHSElUPjS3dsRTetnBb6a+OTTQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-win-x64.tar.gz";
+        hash = "sha512-Fd6/DUfn5oKIS2nQIcyqdF5dpQWsRH/tsciFDHl1Pun7NInAJQu6CbngQDdQ00n1E6pv1qWq1VDcAO7yJdrAJQ==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-win-x86.tar.gz";
-        hash = "sha512-RhPjydJnI+Qb+qp1M09cXYI5n5vWj3vkwE+VZp2Cde7pTzYhbQmk598XZTdTsDZT9GAVUf/0VhF+Gn8WTj2C+w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.6.26359.118/aspnetcore-runtime-11.0.0-preview.6.26359.118-win-x86.tar.gz";
+        hash = "sha512-TiabF1UbUOxY5YdEkFhyKRJeqLABGDjt/zQc7uFy3IyRYxBXrYHJfsBnBiRoUv30jBtH8NKgy1kqVFvPeRZ+nQ==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-preview.5.26302.115";
+    version = "11.0.0-preview.6.26359.118";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-arm.tar.gz";
-        hash = "sha512-APeEHdQPkyvWmN+RCGabsXchfGcwrNi6olcPY01CkAWJ4TxZNM+gEzv9hxG2ahYnBWiDh2D4WkR8CIFq6a8b7Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-linux-arm.tar.gz";
+        hash = "sha512-o4IMtmrfzFHVy2Fig+HTBcei7gFNgK5fSCN9KdH4ARwwfJvtNfPxsapU8eYOfpbK27x+6X1DJgoMJVCixcSmRg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-arm64.tar.gz";
-        hash = "sha512-YFcHwqNOvDnL47hXQs2MOdcAhAHkJ7Iz9zRJcOM8EpC1Xds871HpiTKjnhb+frMBMtDO4tDGvJLujrhfrmo31w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-linux-arm64.tar.gz";
+        hash = "sha512-mT0KX2gn5sH9UH3sVQ/h17G06oBVeguODf0QGs7UYiZI5SbrcZbFJRRnptpHuAdCAPup+MjN8JDLPmIHzh1Orw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-x64.tar.gz";
-        hash = "sha512-34Rag66ck4knFYNkK4N0eZDJWOv/n4yAj3oZX7eK8M3y5vmNVeG0K1dmQ+OjpULm99mKI0JQbyFraWBCLz+ZUQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-linux-x64.tar.gz";
+        hash = "sha512-zlUwwDFN041vG4NI+932U0HO4x4F6939eQaTfHhdeZwNK5X5INBFf13lNxvQ7emN+f2MlYjuWAKYZNWZ3W4VZQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-musl-arm.tar.gz";
-        hash = "sha512-+z+A/3vPzAtKwxx4CKLwiZRFILq3i7d1IhXcdoc5I7bNSm6Muoj+hhAxJOCxSJRx8m4IlYYGsg2sVX6tG+FgVQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-linux-musl-arm.tar.gz";
+        hash = "sha512-hJBjviMNThZu6N4UR4kKAZomShoIKjy18K8vCk5bZ+du1u4G65WozfoT14pz1qETXHXkpBiaZVILBBqGQ0CITw==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-musl-arm64.tar.gz";
-        hash = "sha512-4DJrJ38g6xF94omMyT0wasjOoOuHHpEC79Wx5QFDlL2ilFD7JhJWWiuWn7lOZ0Mc0PgxQO6Q+myqLT3P1qbDTg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-linux-musl-arm64.tar.gz";
+        hash = "sha512-1v/mUA0PAwDkNCQFmm+aw3pEw0KB2vvwMar9AAlPSI2M3oMO3tkUuq9sGdsQGldOMo2tVagsjYxKNPl8UviPDA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-musl-x64.tar.gz";
-        hash = "sha512-tpxriicKcpgiEFNX1rgVx0P+maxDgaUMJPOsCv1uu8VJ37AsR0uYi2ma6XlujbEBP/8CEX1Svcig2Oy3cZH6UA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-linux-musl-x64.tar.gz";
+        hash = "sha512-uoU77ujbyiGqVB1qDkY6fGPpqofvsHXitt5UZfBym7kUB8LnZR+csFR80jxOhn2EMKAhcIauGAhZ+7wNjUlVJQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-osx-arm64.tar.gz";
-        hash = "sha512-llr/5a1kNM9FtraO26ceGqiWB/+Ji+chATkyK4nEIHFyRhyn9tDWMuxPywpU9tXUVBfo9ztemk2dYPsawpR2OA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-osx-arm64.tar.gz";
+        hash = "sha512-zMiRl5xay3yh27cZOWf5E+Gk584ihcse+oWUBZDZtH9ogkjUzNagRvbm4rIw7bqcrE4TyreCgEy4qu/vgrb7+g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-osx-x64.tar.gz";
-        hash = "sha512-eZpF5julkFJoc+TQ5dZ7gXb+2wTXcT55B4YGj66WdP8PC1oUWmRqo1aHvkII+5UJ+a/CqLsbph+RUucZ4DzO4Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-osx-x64.tar.gz";
+        hash = "sha512-NBZJ04R2nPpPi803RtD1dMzOmbSCQHk2RZBzv2V72pDhrk7Fr6TEF6NUP5j0BvIfiEP3Tg7+EHo+n3W+ITTu3A==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-win-arm64.tar.gz";
-        hash = "sha512-thTay5LUKP8jdTsfnvpvtDu4t2vI4aC5Wz8NcvKP+mLVeiNQDRR0SVefVS4BbvA/iUNw39jmxMrE+0Mkvfu2xQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-win-arm64.tar.gz";
+        hash = "sha512-UP55lMGCe45GsLk9bN5vK8nuBcs4nsUfBxwLj5kCLTFDi5jUeJw52J1eeN3b92WOxEu8y7n45RzM0TiqKchnaw==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-win-x64.tar.gz";
-        hash = "sha512-eSQS1AASCxOtsjDwRHER8bMxdjra+d7wme1Bi6gcc23lTbID2ha/YRrmAitCM1MGY/cjUjpmGHCHdd+KmR08nw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-win-x64.tar.gz";
+        hash = "sha512-mlqZrW46gQL9rsZOFspFevlzHpwyhRBv70kvrby0gQGJsUQKHa4kTTLTBrkqE6OAjvM5dVPIpOpO1FkTWwVkMA==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-win-x86.tar.gz";
-        hash = "sha512-5OUAhvISV1bBoMVUrcOayk6kx5KpsdV7/zhkFU33unIjS1PwHcpjHRhnbOn3c3Zk5xd/m26R+RLAgTSacoanzg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.6.26359.118/dotnet-runtime-11.0.0-preview.6.26359.118-win-x86.tar.gz";
+        hash = "sha512-0Y+u3AJr4HBCE4MAjgUnmAWclbss/1ZEpmhEmsxyVrgbQY7NXrFbxQ/YMd35T2PGo+GjrzMHkIvp2dobAEV0Ew==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-preview.5.26302.115";
+    version = "11.0.100-preview.6.26359.118";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-arm.tar.gz";
-        hash = "sha512-DMBxgr/NWconeCKJy/VvnC7fAaDZpcV6J1A0J4QCkOwrNVShoXfjFOxo7xup4DPTtnSREJrdvHmEYMw9qYrm/A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-linux-arm.tar.gz";
+        hash = "sha512-JXzSqyac/s0O9+Ps4DxBcof/VjPSSWYoMRn3ukw7gCSG++KN12zPIu73ce45OSohUKrE1vnvIVW/WZ9cfF6fgg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-arm64.tar.gz";
-        hash = "sha512-f8cw3FmSZRfsxKp2hm58YvUPxzMfCxJ8nXeJOnFpHb5XYmXfX4Qgikz3jmxtF3XNCS2+BcnpxQrwF7s9yUct0A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-linux-arm64.tar.gz";
+        hash = "sha512-ewhYzLnuVaaWhYAV5dW3zI9uEbkGNM3HG9dmP5vwioGfcsPqHNQZm9OkeB6ZqdOu5YzSBKl0n6Y3LmtR8UeDUA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-x64.tar.gz";
-        hash = "sha512-nIk0A5iFjm41vbE3eg9cTYgUGp2tNzA2g8d/b9BJi2pLQ1o0h1r6oCEpg2IuyTeyO4sX41OEAfvb8jTSL4npFw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-linux-x64.tar.gz";
+        hash = "sha512-jI/Oh9UzLdanQDwWuxJPZXVOKvstiZLMwdKVmzF3X8Q/cABPMXzHJFsLY+x0lZ8TehLv69dfoMbFhlNd5O2o4A==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-musl-arm.tar.gz";
-        hash = "sha512-qcEJiu1lkfCsVcNLQg7ncGuxxUSkhrZ4xb4OzMS6M5z3nWkwBvO7JrVigs4qk68paf7UdC5uT7P1dNDqT00XRw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-linux-musl-arm.tar.gz";
+        hash = "sha512-PJaK3k5KGRK6VuLiXtxw0IKiaiGT6XeztfEbPpYX8n8VcWbuG2LZzTE8WYa7ED2e0S2kvmQs28HI4zykVPCiog==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-musl-arm64.tar.gz";
-        hash = "sha512-BKsPhx2ymMhiPWzqx3ycrSY7ArxwtYcmJd26+LXevR+lxknfuBjEfrbX2r6fKKyf0QNNHHdJxDwelDCHwC6JVw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-linux-musl-arm64.tar.gz";
+        hash = "sha512-sTr7e1C3eJRrIbbYYADZBkK4kLLRR1P8bp1/Fkqse+dv+Ar3Bksg1BHtsR3xo2CVaUcLrPmUSZl0obNEK3T0aw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-musl-x64.tar.gz";
-        hash = "sha512-+Tc0LM8vmYaKsEUTgG/tvmnL77hhbhm+NwFk4uFke2I7MjG5pimbtFdR688T3gQQJr86dxK+pqMbZKQtt5RxyQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-linux-musl-x64.tar.gz";
+        hash = "sha512-mO5I151JSpEgLTYljdDzzH1bqPSYhnC05N6JwgGSTrJUxjIIARMyrmA0dtq0BUsON/iPWejOQMnWyaC5Tz2PkA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-osx-arm64.tar.gz";
-        hash = "sha512-eftGDRYp9Rb0y19Yu/TV4u1pkLfeXz8Ru8dfKHEkWzmyxLlthjRkbDADX+vailEF4QCHgHi6L3R1/+sLCCOvGw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-osx-arm64.tar.gz";
+        hash = "sha512-XYe2+sBM7NgSz1BNeKlQZEE2lRwwkGaprADQJyZ87ryYOYAcoJ3e1ONQk9N81mCqP7QL4eAkqISbut3X8RM+Wg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-osx-x64.tar.gz";
-        hash = "sha512-/4QQgBRJ0nRhFzNV4W9BcGhLbJcGgjRfVwB8/qQ9Ze/VodliuYgW3hmqExn+DKLOdvMLKczi5N367bsxaQSbSg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-osx-x64.tar.gz";
+        hash = "sha512-ISZqBThnBu8/xPaoI2CchSes+IsSKZcWaLhkwqZ/90CVOut8b8meK+eZh0kYd2dwlMx3SiqJjlK21dUZC0ZxLg==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-win-arm64.tar.gz";
-        hash = "sha512-gkAhLWUnQEQ5KSz9XPviVPB82ekAn8ZA9E43d/LlDxc2njOZ9nm2hGOx/4X0REhGT8301RkfGTY1y4W6OgGz+g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-win-arm64.tar.gz";
+        hash = "sha512-kIYMjdFlM1YDx7qevSfOUSqOlHBZ6X+gOBdN9/1ZGo618kZibgBpv58FZrir/LvTSXaOwcrla/52udxCwqxmZg==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-win-x64.tar.gz";
-        hash = "sha512-7TG78UwES7xwiZmNxnBhBOvwxqKQ9UOhwjk5Loz4uXowGHtQMP6jKITNHc0C34F1JiBr3cmZZTRGCoSijoRGbg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-win-x64.tar.gz";
+        hash = "sha512-03fI4N1nHeXYPwWdL8Ee66fd3QQ+PLUC4e474aRiCeGDBqLbThI2YEMpVGORQ9/qQ8l2cg0YjGniukh9uBUACA==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-win-x86.tar.gz";
-        hash = "sha512-gXhe7UQ3A1pBxskCaBZ7vbbrmQttkVlhdl+uEzdqh2rNg0a9sRvJSWf66sMEmOxtGtKTwb3f8+bwlDyVFZXBCA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.6.26359.118/dotnet-sdk-11.0.100-preview.6.26359.118-win-x86.tar.gz";
+        hash = "sha512-GCZgT2AxsclHwIxaHRa0upyH/llORXHTmKeMsyC9GnBSuStHRY42DGuTS6hRFi8dM6bG4sH8KobYpnZaRprrBw==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 84c6f24ae33a..4ffacd63fbe8 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -155,12 +155,6 @@ stdenv.mkDerivation {
     ) ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.patch
     ++ lib.optionals (lib.versionAtLeast version "11") [
       ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.2.patch
-      (fetchpatch2 {
-        url = "https://github.com/dotnet/roslyn/commit/0efb81ea44ddf262eb50d71c9d0f1728e2ad7ac6.patch";
-        hash = "sha256-ZZZGMtO1cuvywhPpmwF8PFAGnuidD3yht2TVGCMjVZ0=";
-        stripLen = 1;
-        extraPrefix = "src/roslyn/";
-      })
     ]
     ++ lib.optional (lib.versionAtLeast version "11" && isDarwin) ./fix-cmake-darwin.patch;
 
