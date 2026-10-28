From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] dotnetCorePackages.sdk_10_0: 10.0.401 -> 10.0.402
Date: Wed, 28 Oct 2026 16:14:08 +0000
Message-ID: <580113.patch.3d8fcc2d1e81@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/3d8fcc2d1e817bfbcdfd7f77a4b68874a4820aeb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ae1de4500eaf4cc0e662debaac1845654e8948a)
---
 .../dotnet/10.0/4xx/release-info.json         |   6 +-
 .../compilers/dotnet/10.0/4xx/release.json    |  14 +-
 .../compilers/dotnet/10.0/bootstrap-sdk.nix   | 156 +++---
 .../compilers/dotnet/10.0/release-info.json   |   6 +-
 .../compilers/dotnet/10.0/release.json        |  14 +-
 .../compilers/dotnet/10.0/releases.nix        | 458 +++++++++---------
 .../compilers/dotnet/source/vmr.nix           |   6 +
 7 files changed, 333 insertions(+), 327 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json b/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
index f7129353c53a..008899bfc288 100644
--- a/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
+++ b/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-MRnvrUqWXFub+H/HldpQF2z/cwR7OWmBcQs/Gu+31q8=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.400-servicing.26379.115.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-ZEVODLaRCex4RaWJdtWY0v+ryowNxR2OB7ONYygNQcg="
+  "tarballHash": "sha256-tNGgHdFC/Ipyaw6ex0iFcdurEGJLSYvqgYM3nM0Aiyk=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.401-servicing.26423.113.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-44rH2sWd9SZEUg/06qJ+lH0ojl1PajZbbZ88eV0i0NM="
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/4xx/release.json b/pkgs/development/compilers/dotnet/10.0/4xx/release.json
index f8aef64aaa68..98fb85bc6db1 100644
--- a/pkgs/development/compilers/dotnet/10.0/4xx/release.json
+++ b/pkgs/development/compilers/dotnet/10.0/4xx/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.12",
+  "release": "10.0.13",
   "channel": "10.0",
-  "tag": "v10.0.401",
-  "sdkVersion": "10.0.401",
-  "runtimeVersion": "10.0.12",
-  "aspNetCoreVersion": "10.0.12",
+  "tag": "v10.0.402",
+  "sdkVersion": "10.0.402",
+  "runtimeVersion": "10.0.13",
+  "aspNetCoreVersion": "10.0.13",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "e34a38d2ae1fc26406a317517196e55c68ff83ab",
-  "officialBuildId": "20260823.13"
+  "sourceVersion": "a8dd0577c5c13f43a2f57fe33b4ff11b90f6371e",
+  "officialBuildId": "20261005.11"
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
index a69be0484eea..794026ff1b74 100644
--- a/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
@@ -11,8 +11,8 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "10.0.11";
-      hash = "sha512-hMVB326ViZa64sqR9bxmf4oB41LMuaTrGRfihXZw3dylFRFfZPutLwJrKZmdisSvBcNM6kfuY7vtj9vdR9IbuA==";
+      version = "10.0.12";
+      hash = "sha512-opT5P1p+CG70xGaveTgq3Q5OZKd7MZ0Rs10x4Tewl6bcPbu4SLo4F0n6RBCInvBKxoR10T11+X0M9dgjKEfucw==";
     })
   ];
 
@@ -20,89 +20,89 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "10.0.11";
-        hash = "sha512-ktHa71j6xxZzaSYVn2HKips+N5FI1BANjhvRqeGf4oW32orhMhI6kSNtt9M8qy8XStB8LyNiO7kZnoOXS2FhBw==";
+        version = "10.0.12";
+        hash = "sha512-5AlRS9Ur+GFEc7yio6AjDgZpaHS8tTdQeGWCVrd/aXI8l83+Jiy18zXTkF9TjSr9pi82g6HNlHwMbpiCIes21Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm";
-        version = "10.0.11";
-        hash = "sha512-9JPrO9bbmHl9HK8UPzs57zILxc/irSC516X+XzHPwlzpCYL9aMeN7linRiE+UxtzZy1A223Dolr2jXSVPr7QBQ==";
+        version = "10.0.12";
+        hash = "sha512-KRsTyklCGJ/9OZhUL6REPWjIXvx7Sol9cJrNC5ecgSMIyLvC+xD4v5N7Of8iXPFN+xrANynx2Q12rFkHbxNjdw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.11";
-        hash = "sha512-81IzS8gr4ALeO4toKuwOTHZCLC2h/MstyDKSVGJyUHbtNU3GZtxt6rTkP3PhxyHjg/Fg1/sWrydNCevmNA2SvQ==";
+        version = "10.0.12";
+        hash = "sha512-lSo2UPmA2/R/yjddf6tzezzbUHQgK716TUxjc6vxm3XjRCrSvCAhZpRb/+BN+4BrHtTdfV/n4fmjniJ4rLj24g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.11";
-        hash = "sha512-EtTwxmg9PfefrrT73nNntoxnbHN7h4X6LlIm/ZJq0T/9J4uf9MnlDzAru+HwNof+f6hOvI/kwwXxM+WDPJ41iw==";
+        version = "10.0.12";
+        hash = "sha512-Bj8DnDfxqaZuKsq5JrkgNlgpexNxM1omyqIVBb7PztrGPvzTO8vWMQ3qvyJc95P1xdPVuukV6I8td+v1S51wFw==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "10.0.11";
-        hash = "sha512-kb4KNaI16vCAPnlAttZkf8oIBRHoUgj2wUBhc9BciDI6Ue/WNv/EGIISiUIpelKgF/flafOvexv/Gpt61Io/+Q==";
+        version = "10.0.12";
+        hash = "sha512-hBrbpFloNh3BlCDLxPff3ElYmGUuQM2ZTKlYRtGXYak9e+0nDMSmtQcxApMf06f8M4mGyEsGCSscW0BnuJuE2g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm";
-        version = "10.0.11";
-        hash = "sha512-8ybmrjBHA6LSL1348beg7JmV35gBxRZA+nC1P6WAcLB9fxerz2PUJj/PIELFrmWt7CCHJeQahKPM05g0pLOoWA==";
+        version = "10.0.12";
+        hash = "sha512-sKqE1DAxOpf2S3TLJSAFlrA1/Pi01ZDkG2BfX3Z1CAVlAbHUBA8QtPaFAZHxY0WrTU+QYX3SSVZthDNsuUuvYA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.11";
-        hash = "sha512-qd9nAwFm6yTdRjzB/kYC5V1ZWHEx0D9lSMtp5NVnGRg8nFT6iOmE0946fRqeV22YSrVoihkvymE/V+/LRke+ig==";
+        version = "10.0.12";
+        hash = "sha512-lTWbbGOBUmKXj8C+b5wAedhehIBO8wTL9jNVVpsEMZeH4Pld0q7x0qoSsPLNY0luSwz7JeyNk/yyZHsM4HGGUg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.11";
-        hash = "sha512-xzT3xSscegBsQMjf6IOLE5Bf6b22NjeEkCvXba6D/1Xx+ieIysxzZliW2Q9CdQflgU7HvzvioYNLoATowC+/nw==";
+        version = "10.0.12";
+        hash = "sha512-EQ+HtSVgpCYFcKjcQPDhQazwnuy8AeeSoTudz65Kl1/8B7U5JDQ6tmV8uFhT94tXMnEs5XMoaYXcLOsBcgf8gg==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "10.0.11";
-        hash = "sha512-Y/8LzYfB4LT6GPvqmfsKx3+LkTzHoaRP7rn3dC5kRc84Xsiio8oyEegPPP5P8XzZDeA3lG8YzA6cNMZQgjRRlQ==";
+        version = "10.0.12";
+        hash = "sha512-Lsw9zALZkoKvYWMfMbNNcCNH5UcZGfi60Dylr3A7vkUIbHDTY+c0IFLO9I6YKA3pBFCVBeoUOoQuF2m7N8QJ6w==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm";
-        version = "10.0.11";
-        hash = "sha512-qBL6mDCXONMCVnpyBjnyE0F8Gw6Dzqs95TMlaYLG9AaL+RbPIqoRE0NM5g0OZCGXgo2YEJuRUvzAKOMsWz23mA==";
+        version = "10.0.12";
+        hash = "sha512-kmDNhnVy23gM+N+vBnMBB/a/J27U30AAapkrLN1tcXMn6DbOB4721XXWVu0oOMljQobIChXBqqVWf65bbAVA/Q==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.11";
-        hash = "sha512-lLC312LPXZCQe5x6tCQpMNgkI3KPBNg1GQbVXRsu669eyvpx3NBnMEl7YtJFv2uw7mX6wuEBul3xPuBL980Qtw==";
+        version = "10.0.12";
+        hash = "sha512-gd5Wg5d8tRUAEf3kUuq6Ha/FV70VOc5iHOhn1rJgxSLQfVJS/RYhQoKa24cu5VbfFzBtjt2XwnNa9NHLL5B5ew==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.11";
-        hash = "sha512-zqZTeuF7gT7ZwAgO6JMuJfaFDzqsrxU8UvYP2q9ZxRWHDOAtsxMtp/8Yc+WUPl3FJGi6jw6KJx8AWYeLQ4JXJw==";
+        version = "10.0.12";
+        hash = "sha512-YXd3x+3Wk3Rf4L1Lk1cCWNuHj9chmQw9iHy7hg3OTGi1WSvH7VVZiOiMpg8GXzGjC5aUwwn0vMVFv6ouyRlSPw==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "10.0.11";
-        hash = "sha512-mNepSLSVvthaN56/UO0kqqbjo3svV0yTQu2BHaKYYTwkePP208VyACgyElVqTVXNA5uKFN1rfw5AWcOG+Z5+FA==";
+        version = "10.0.12";
+        hash = "sha512-55sgYLEBsiApC4eMoTXCeqjGhYMtuViG4z4xHFUv3bo3eq0ZxFNgscRMvWRy6E6Awv6dviSWXD3Gs/sP2eJvSw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm";
-        version = "10.0.11";
-        hash = "sha512-Z0Fuv6PnZAYLVu8FBbbeXDkrxelSP2Admr9shitvurOqXqtD1Qnw3kwKY5nQLzgBwgMqGqsSOWpsjqbHc/D23A==";
+        version = "10.0.12";
+        hash = "sha512-hmEvojeN3G7K389/FNY3DU1qmqC2DrZ6uG9nxZC7eYawcRgsdk9JhBzn7IhpI4qlbVavtTrHyYTizTwK8FLg8A==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.11";
-        hash = "sha512-KEPEO4fv1z46Y6Ru8G0KNHAgzNK+IjtTJI6QsCRmi+qgNJzOBMnBI9jFC9iMLRVaFzeWbnaJtmCXI1C3D/Kcpw==";
+        version = "10.0.12";
+        hash = "sha512-SvDXxq3E+GH8hZTaS1e3wLkAzSmoN9iDtQx9BKzuSU8BMlYpRqKs/SKbiHWoOUgfMEpKp2itLwMzgZo+jhHlpg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.11";
-        hash = "sha512-BAQNYmn4y/pUeNQSya5QllcN8VHebtDuMh4a4m7Onq5j/x1Mr1N+1NW3qX0RwbW6ePrjtW7WR+RFKTgX5KaDJw==";
+        version = "10.0.12";
+        hash = "sha512-K34oso00OhUR1qTIF6l2s7Lf/ey+6wTFa+bmwxp5xjou0/r/DbKV2IUqRvZap6twe+dcRvcXjbB7zVNZJ+qGxA==";
       })
     ];
   };
@@ -111,119 +111,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "10.0.11";
-        hash = "sha512-gDHFTYuhJV+0Kg+lmwS6CZWqoAc3daRCktKmvZ4PqjLD9h9ZNNYKZBhP6Y6hnaq1V4T4qN7M93dVwZtUdRpPeA==";
+        version = "10.0.12";
+        hash = "sha512-qUics32CIS7BxSac3U+LlxOaaIRDtSuwjUARAS1ZPoLmhETD4Z5FpEE1GQxzKqhlK7IId0V9HuaU6PCWFFw6OQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "10.0.11";
-        hash = "sha512-2lKSs6dpNXSgX9Wuj2iasd52IPUL/VgP7YLb4CB9OnytsjFfVkQEPIAfIe9Dy2ke3Lsm/OotZVNjJAJcnak5CA==";
+        version = "10.0.12";
+        hash = "sha512-wi7jZfGEVTuajiD5Rx/RL5sGRGcHn5d6UU6o/H6IhexDHlVpaPGt5R6JicIcEEietKAYEatuMMzsSnFI26DIbg==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "10.0.11";
-        hash = "sha512-jBVAhk1hdU+IkKJ1qkUODvsj9Q+VZlrsIYwECWgL5ItiGprBVzoQPxJg8Ei9ZZ9fTn1QmcYRMu9g0V/HXmkUbQ==";
+        version = "10.0.12";
+        hash = "sha512-M3cZRbtrCjFV1aJ0eA2MbIBe2CB3XO56dkqBoRjIyhAKo3luCzk7AqStyr5u4/7an2/SF+6ejhazWtiAcdTlsA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "10.0.11";
-        hash = "sha512-ef6XpQH4KI7lukxMuXnh0iDM7a60cR0tFiynPPmRK7TnOHZXKpwIlPd341kInZJvMw+u2B3qaHb3rVEMIxLWlQ==";
+        version = "10.0.12";
+        hash = "sha512-FWJ8ixsfc+snzowYyAUlRGHehPjH9xtmLg0owWDV1Ju9dUeZf+OKuBagE+E/flME5Hhx7rObgcSVTXQak/wvGg==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "10.0.11";
-        hash = "sha512-JnlrGXHx2XqDHf8SX5rclpBOhB9fyOvcjgRmYV1P4g+bqmBP2ELulaXC6VZ4eZA3Yk/281EUNTtm5JRafvfmrA==";
+        version = "10.0.12";
+        hash = "sha512-yxiNGqHQPwU5ecdxXX8eI07UaQ596TQvydUx8f93p3WF2vJyynw7U9zUK0QspzNix2NzmNxMouUjvXAIO+4BTw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "10.0.11";
-        hash = "sha512-7+/J1t8Daj/Rtrf7ySI0ONwPH/pGXmIClDQKVXnv6L6WBfYBC38azortAsqPRlvJw+UKodGl8nwydxNlxedxCA==";
+        version = "10.0.12";
+        hash = "sha512-8rDt9QoxwXsA6a0tVl9b4fD5my0EZtXvJndCEFESf/H5hSlqvi26RBwfnvyiz3b8wS2pdP8G6H7xqdRJbSVkwg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "10.0.11";
-        hash = "sha512-+cDuH1GmIRK3/3rvrQnF9keE6Ry0RVCXu3xN91riR/hseQqhZ5UcelODFgSvUxspKqKaF7oZQ5kJS2dQw+0rbw==";
+        version = "10.0.12";
+        hash = "sha512-+atcf2Tu2z6hT+MuJQHcHsysHnbw8MS4flOLaPlzhhts6PygqK9g5QDOrSFjOsMoLurbccyr4MxanIP0UEGpkA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "10.0.11";
-        hash = "sha512-WvFD+6nJ8zBDoEqGru/z2Id8ifSm7/Zr/+wkOFWzxQMpRBByYyPxyjaiVLXMB3nYdy0KqeLQnYmF/IcJAuN/WQ==";
+        version = "10.0.12";
+        hash = "sha512-iPpHFMcrH8KdkNomgTAX/T3SoBBTWb9iWVIFhHqFfU4lwXo67QK0JbMA9kG53i1VEYMrdbhQwRzoHyAKF4voBg==";
       })
     ];
   };
 
 in
 rec {
-  release_10_0 = "10.0.11";
+  release_10_0 = "10.0.12";
 
   aspnetcore_10_0 = buildAspNetCore {
-    version = "10.0.11";
+    version = "10.0.12";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.11/aspnetcore-runtime-10.0.11-linux-arm64.tar.gz";
-        hash = "sha512-lUn3pZ1db33T6WW/iGMWmLI5dK/0401YkDfWrpo/RDOQKIG00j9+GGAquVSCP1vjUBUFSm7MtXBBsPINkoc+1w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-arm64.tar.gz";
+        hash = "sha512-m6mIkFeouKg3EJnx/JnGcQtyP9A1mUEYO5pQQLfZ+38DvAa32tEAlp9D+FLaiLbYQ/bHmDyGaRWUYSBDIz8uAg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.11/aspnetcore-runtime-10.0.11-linux-x64.tar.gz";
-        hash = "sha512-TGvgYjMwB05pnauAhL4Vobrrt6UYwN2M6Z+Tz3l3fNRvOjjvnSXtwVLtYG8IS2Nza9nkCC6zLRiPw1e/asTR1g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-x64.tar.gz";
+        hash = "sha512-xIn8Op3MhfJPLVLpqBtG/fUa/8ijYNAI29Xjt85SSWmtxKVPVVrRPim4IvWe0crpeFYIy6wigvLJxP2kXCHH0Q==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.11/aspnetcore-runtime-10.0.11-osx-arm64.tar.gz";
-        hash = "sha512-cikD+WGArQJeYC55ZFAMh7A4X8hiv32zwXTV7iDj0HQE4Q4Zw4vVffCB6rCN+KsG9fXTSfoaHDtsR/aAUsMJ8w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-osx-arm64.tar.gz";
+        hash = "sha512-vdmi551b2b10muSGlJbqQ1uURFvCyI6fv7qPfljOb3yQGsaIVdbxcOCxjlFPwPopluvPoOcdQW4RotZBboI1IQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.11/aspnetcore-runtime-10.0.11-osx-x64.tar.gz";
-        hash = "sha512-P+1bUkNrtKR3lV4qy3QQzhAP4svrln6bYN1cTd3ewQhUri8LiVy++4Y17U3joJMz+xbo7jbLvvSbHZYydY+Gbw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-osx-x64.tar.gz";
+        hash = "sha512-rSN0TYzwjYAOYFy+cPaulyhrXH6eInpztrkhPdzUY7VemJo4mHedm5aBFq6cFPddxU4VPgrEVq5wF3TjpLaROw==";
       };
     };
   };
 
   runtime_10_0 = buildNetRuntime {
-    version = "10.0.11";
+    version = "10.0.12";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.11/dotnet-runtime-10.0.11-linux-arm64.tar.gz";
-        hash = "sha512-KnKaTv9qVeJxs659Tyvpiu8W3yLjuTFoJ1WOIE94gbvwt7n468+xoUGch/vLigD1vnK2R04CxpXDCyxSuvtl7Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-arm64.tar.gz";
+        hash = "sha512-rB4AkDkQhbpwx0V62qqPbMINwha5s2i0InpCfeJxcI14M4DHuVW3vkiX/ySEn75cO37Byxw4NFpyXemjgSKA6w==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.11/dotnet-runtime-10.0.11-linux-x64.tar.gz";
-        hash = "sha512-ZMd6X5jW38Yzk+1dL+1HwoVcfN1DIgCLOxPh0LcQrvwfun5WYS8l9+iisbbO9c93yzqDT/NoXnI60oZwPDOW2A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-x64.tar.gz";
+        hash = "sha512-WDiP3eTxO9cDx6b33vszALF+Qrpf6LylAGb4D2SsdAZiDc37Sswe/3mSdQyMxc/4Np3RLQlzDIqeh2DWAy9/bg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.11/dotnet-runtime-10.0.11-osx-arm64.tar.gz";
-        hash = "sha512-6WqKgQjVo7cOgnVnskk+3lQPNwXBIJ5/NHNrpqo5jdTQ0V8x62Z8nMo9vNMK2DsxWobV6aE/0sNw4vwM7OckNg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-osx-arm64.tar.gz";
+        hash = "sha512-0bQiwq/stedBQwWEw+GIfV4PLfMhqA1JL90T2Mf5lXnw278040i8USyydvD4a0ZFQjoDLe1SgIt0q46w178qbQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.11/dotnet-runtime-10.0.11-osx-x64.tar.gz";
-        hash = "sha512-ysotsQD/gd0PEfLQS6HaiR2quaAV2tSqfdDPYX4qBc+y7kOU2k9FW8YnSNig908Ah7l/zqBfCGkat1Zy3Xm8Vw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-osx-x64.tar.gz";
+        hash = "sha512-xQGTV8nY++MLSeyPga6FvlanhNi0t19HDpMVg8OeCCdzwImzl4WzIncKKYqwhjbGsw5pWiOX/DEQYPc8mHQ7SA==";
       };
     };
   };
 
   sdk_10_0_1xx = buildNetSdk {
-    version = "10.0.111";
+    version = "10.0.112";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.111/dotnet-sdk-10.0.111-linux-arm64.tar.gz";
-        hash = "sha512-HhFd24UJUNRRTWo7MrLReyQKTw9As3IC305b32gyoOVGci5r+bntfffMyzTfX15IvLB1Mi+wGBW//G6cI5mfDg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-arm64.tar.gz";
+        hash = "sha512-KXN4s0fUT2Gf7IaJgyOJTxQWKdwKs7cCXIbwJaejHJjm+odO8sRz5zvXPPNwzOUVTfRxzHj6c0Ird1i06j9cag==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.111/dotnet-sdk-10.0.111-linux-x64.tar.gz";
-        hash = "sha512-quIhvpajtRDVtv/+/GnYrS+llaFDAplBkxa7ccZfJgpFfKmvJNBE4XCbKKkRh5jKr+xTXM/lj3dnxay3NcADkg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-x64.tar.gz";
+        hash = "sha512-GslJ39OSmFXjoQKlsS+EOWenhK0tkR38//ar34Gi54vM8l3cBVVH3gKzYTO/eSqvl/y6jbiqa1KsLgGLhpNdBQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.111/dotnet-sdk-10.0.111-osx-arm64.tar.gz";
-        hash = "sha512-AjEkZ46Lubpobi8oe8zxTCvfRmrrEUgZrkJWqO7USk+7iIpXruHwd7gHD6WMYR/TOwvolPyLDKsuzkrc1APqMQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-osx-arm64.tar.gz";
+        hash = "sha512-HP4Soa44PuFfpGNsFjDaeGGWPdxNBSLEEtY8kFcOqH0QHmvf973CcD/EKl2c4y5ztUWYQcKZASgnmgrmQglKOA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.111/dotnet-sdk-10.0.111-osx-x64.tar.gz";
-        hash = "sha512-lUlhjlnGFd1H4v08XYl8b738Sjzj1pKPmdy/UeMgI1lUGp029ixs2NDtMqphu8TsGRsRRtQc9fsRIfA+dvSEtg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-osx-x64.tar.gz";
+        hash = "sha512-gVez/iSjlD2lfjnaCFxXxDRd1M3vAAWJNbdTzs+AQLsCKkyTaO1BejrVDeG/iVCWQJpL/rrFXUZtW14eqPx1QA==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/10.0/release-info.json b/pkgs/development/compilers/dotnet/10.0/release-info.json
index 38d6380c2114..9f2d0027a22a 100644
--- a/pkgs/development/compilers/dotnet/10.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/10.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-AQemqaynY1/LZqkN0iJp5CZAeXziugcxyGabpZ9OMQ0=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.111-servicing.26373.116.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-NPGVrxIG0Hg3Gy0emGeUmdAStCpAK4W4H4Rocr70ewY="
+  "tarballHash": "sha256-XDpdzHdslNMUhTzPJNOitWJ/IknH3vuKjwy63o7NRjE=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.112-servicing.26422.108.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-95RuI9nqT541WYu1ONHs4VmWiC9pkQCbc62pNVHte38="
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/release.json b/pkgs/development/compilers/dotnet/10.0/release.json
index 596a731fe2f6..396210245ee8 100644
--- a/pkgs/development/compilers/dotnet/10.0/release.json
+++ b/pkgs/development/compilers/dotnet/10.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.12",
+  "release": "10.0.13",
   "channel": "10.0",
-  "tag": "v10.0.112",
-  "sdkVersion": "10.0.112",
-  "runtimeVersion": "10.0.12",
-  "aspNetCoreVersion": "10.0.12",
+  "tag": "v10.0.113",
+  "sdkVersion": "10.0.113",
+  "runtimeVersion": "10.0.13",
+  "aspNetCoreVersion": "10.0.13",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "95017c711e6afc1085133d440e42b4bd78155701",
-  "officialBuildId": "20260822.8"
+  "sourceVersion": "4099f83977f4d29604a9aeb971fb0a7bc1d5f699",
+  "officialBuildId": "20261004.4"
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/releases.nix b/pkgs/development/compilers/dotnet/10.0/releases.nix
index 63e0040a03bc..6e25f6eeb09a 100644
--- a/pkgs/development/compilers/dotnet/10.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/10.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "10.0.12";
-      hash = "sha512-9mmNHtEqsLyn7N6HFgBnMzavxii2O+lwCHLPiWPw3YjeNjEkmY2iHecaM5SCF0ywuSJy/5cUMm+yIcXkajC2Iw==";
+      version = "10.0.13";
+      hash = "sha512-GIIEHQIsQohxLcoFf/OJglifzh33VDyJXRR8V5q1HupJhmV6GkIvWbZgoV97nZGw07UYaDjgsDLqYQ2lFkyM5A==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "10.0.12";
-      hash = "sha512-fCG8AplzhdByuZbdL+cdbxdwkLaOm5SQEyhIczrsvdhD3heFAXmSpKYaoePyZKcgtDO9e58sxEUq49s2xkBglw==";
+      version = "10.0.13";
+      hash = "sha512-/ds8Tnf03b23EVRv37C6iOXVleTn8zpNVYeNayDEfUQ2WAyoaulbbDYT24nCwSPXXqu9dGXR06gbISt329JOjA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "10.0.12";
-      hash = "sha512-T9zZjc+5Upl3NgL5GYurawa0yAmg1LrqwJOM+k/UaqGto+gbtdg+cZlkHmAER+nazXJX2SyUsc9UN9bXsHIt7g==";
+      version = "10.0.13";
+      hash = "sha512-82kRjGFuI7oE0u1WWeAhku2t7mRcBQSVPFU1jVTlC0S+wBtfKVcnP5ylUnELTLDYqZcdjYu9IwVXfkvL6cZAVw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "10.0.12";
-      hash = "sha512-uN98mMdrujRLQdIBUdx55aTcdktf24k4RP39uJW+BSR9MctOk0Urpmi+svP2Kj8w7YsSQuBregxTsREl/Gm6KA==";
+      version = "10.0.13";
+      hash = "sha512-VE8mNXuWljFOtfjF58uHz+56F2sC7ahlco8H9/Xu6We0+kRsQkVBJi7H9RlmMxx4cASyJfydSeNku7Q97MaV0A==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "10.0.12";
-      hash = "sha512-qeOTK9DRbWx4/eebXG1v50ykEEmD9Uvp8J1iCFqnz30Wg8s8vfPd2tPpqae0wMnSYmdvKCmTCEg6/ZazSsulYg==";
+      version = "10.0.13";
+      hash = "sha512-N0hYFEX3bcXO27yi2yJueXNm1ziCqjMSEAbbZwIvPR82tQjPVM8n2IpLED1Jq7ut8ZJlBvTUbn1JK+KYhILlQw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "10.0.12";
-      hash = "sha512-opT5P1p+CG70xGaveTgq3Q5OZKd7MZ0Rs10x4Tewl6bcPbu4SLo4F0n6RBCInvBKxoR10T11+X0M9dgjKEfucw==";
+      version = "10.0.13";
+      hash = "sha512-0X3X3VG/W+UmO9EiS88KlEQ8wppRe0bctvc5b6qu8tFBxRFfg/NBwriNeR7LMYa0AzNachpvtmkXHE6WyI5zJg==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "10.0.12";
-        hash = "sha512-uAZJJK0NG+LgvW6yh4d4NcMRgfUh50mdfdpM7/u4Dt3E1XiUjH6vPXTSl0FCisLEpJNouggLwyUhH7XrUQ6vpg==";
+        version = "10.0.13";
+        hash = "sha512-W1OSZ3iDAzWFspWzuJ6k4WUPndab4R6p2jj69NcI5G751Co081XM+K6BSAISQx2Gz9BlIP9f2AwgQmc/qWUVsw==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "10.0.12";
-        hash = "sha512-5AlRS9Ur+GFEc7yio6AjDgZpaHS8tTdQeGWCVrd/aXI8l83+Jiy18zXTkF9TjSr9pi82g6HNlHwMbpiCIes21Q==";
+        version = "10.0.13";
+        hash = "sha512-+oFHDejFRowp86/LQ1YMNf3uRWc2v5IkRAe2za/khdJ4zAbc9LuvVAv+XRu++/Nziyvj4tFOB8KRPtMKXBl8IA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-Bj8DnDfxqaZuKsq5JrkgNlgpexNxM1omyqIVBb7PztrGPvzTO8vWMQ3qvyJc95P1xdPVuukV6I8td+v1S51wFw==";
+        version = "10.0.13";
+        hash = "sha512-EN4+Spucp/yPiEVTygA3FTTy9noYDxnUDDb9mQ6PB0BkSn5IN0lhINOPuqh5Zxj29NJU/59E1HEqLzbO4TFEvg==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "10.0.12";
-        hash = "sha512-hBrbpFloNh3BlCDLxPff3ElYmGUuQM2ZTKlYRtGXYak9e+0nDMSmtQcxApMf06f8M4mGyEsGCSscW0BnuJuE2g==";
+        version = "10.0.13";
+        hash = "sha512-xCcpVW3jRLfLScyeXIDiJSqpFI2r5+a8SEcjfaH8Htig1CH80Uk+h+0edGvPLaGEgwjJ/70mAuIhD+WXteH79Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-EQ+HtSVgpCYFcKjcQPDhQazwnuy8AeeSoTudz65Kl1/8B7U5JDQ6tmV8uFhT94tXMnEs5XMoaYXcLOsBcgf8gg==";
+        version = "10.0.13";
+        hash = "sha512-z5EQqXnArBulOqhgGZ5OlTknvQbLyuXCXNFYDKI9nswtixz24WvG5KqOxkw59pwTYiZ4Q/7aYQnvFq2SDQMcaw==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "10.0.12";
-        hash = "sha512-qtWP2QEN0FKzkEFL8bsLwgnM91F//kZ5+lEILYKWI6ApnQ8NeVFePgycZSW+OyLFbmGZ/yXCnVQ2a0DKUAUxyQ==";
+        version = "10.0.13";
+        hash = "sha512-tpd4KGVdtjbQ3yUOcLhwqr3gNeHHnduvAM2giAymhIOpxFIiswHrmvzTQkh197MZk9ktvU55aSBkmJR6Y/lV2g==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "10.0.12";
-        hash = "sha512-gVS5PyGXXK1vvHoGSG6NBnS+ApD7VzWdhppjLrK58iD91b9pDxXuxpvCM+rFw0fzx9ZebDU3rqujkmE8PKMmBw==";
+        version = "10.0.13";
+        hash = "sha512-i+xeWZgxE1UWyP0PQ/QQUtsQ3VEt+DsjPZpo0Nsr6bUOxMX7MQBct8VtBGJ9HQG98yY/u94pdAPyDY158NFXEg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-DJYyA4ir3z10t4cVWfUYnohpnIHygRzD7DnuShTUL3gNPwUVCRLr0x1FmhWK9CBc3RLF+tbGuPJ0VjHhx946Xg==";
+        version = "10.0.13";
+        hash = "sha512-25VU1INSGwOSmRgNfDWE5br/tHEGYxIG0syS4KNfgC9gOAtW+xk3ommYq8MIbZAiH1UaSCjJ4BDcnQzn4vTlAw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "10.0.12";
-        hash = "sha512-C4lL7OfBZiG8GLYAVahA1GfQDiVFT6CRxFTJBSUnZCZSMobcOcwHxVMyJ+5ALYyIAGO/tG5/3SR8X/uURbEJoA==";
+        version = "10.0.13";
+        hash = "sha512-GYbzBm4y5lgN1+S3SvVGj2374X+XmR7Q8NKBRY6y8TZDGj2TOoSiURg8Ijk5QT56ohIfSbOTCBfFIEVEZtLt9A==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-464y9TftBThKbt1bqJ99SINFQYvp+5ye7ppeSurF55i4QsaX7xm0/05ag6Vbq6CaFriAr3EqX+2G8gkbuAGcKA==";
+        version = "10.0.13";
+        hash = "sha512-JYesh+8IyrkVb24+GrWT/bQjmdPuox7WUd5HejKjeGEaYiV5CkhWUMVh9piZ2HHAnG8MhTQ+SK0t3Lq+S0bZkA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "10.0.12";
-        hash = "sha512-Lsw9zALZkoKvYWMfMbNNcCNH5UcZGfi60Dylr3A7vkUIbHDTY+c0IFLO9I6YKA3pBFCVBeoUOoQuF2m7N8QJ6w==";
+        version = "10.0.13";
+        hash = "sha512-TIxscT7D3tTYA3oRAkjkLuOT6Peup8n6fRvi56RGkDVLVaOK6aREeNnMYva9uD/PxQsyTDvnmpIHZmM7yFr4gQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-YXd3x+3Wk3Rf4L1Lk1cCWNuHj9chmQw9iHy7hg3OTGi1WSvH7VVZiOiMpg8GXzGjC5aUwwn0vMVFv6ouyRlSPw==";
+        version = "10.0.13";
+        hash = "sha512-yJ3xUvojbSbYV4H8r3e3COtAbOoawASogXeR3WLUJGc8GSEAeJagtuKrZy6aE9VqCupXU8Hqrb8hnK7gVzniZw==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "10.0.12";
-        hash = "sha512-55sgYLEBsiApC4eMoTXCeqjGhYMtuViG4z4xHFUv3bo3eq0ZxFNgscRMvWRy6E6Awv6dviSWXD3Gs/sP2eJvSw==";
+        version = "10.0.13";
+        hash = "sha512-uTisbEjLVlrf4gAkvlA/mkJe7ISbhfasVMhMayPzOiw4Qv3doTPfPyn2JzfN0ZS7oKES1p8d7hVNmBzRtwu4gg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-K34oso00OhUR1qTIF6l2s7Lf/ey+6wTFa+bmwxp5xjou0/r/DbKV2IUqRvZap6twe+dcRvcXjbB7zVNZJ+qGxA==";
+        version = "10.0.13";
+        hash = "sha512-RetqimPTPg/yCy+h+qswPCjOB9xl65i5HBgpsrM8HdvKoK9LAB2ZCnk8fVlwCmMKC5fyjo/ZpD4D1H2nGg3JSA==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "10.0.12";
-        hash = "sha512-f4+eWTA0oWskBht+GgQE3tJeJU4X8ZfwavdiWBz/WxEFif4KU1sydVgX69W2WCPl88olcvUHA4be3Aqlfa3VAw==";
+        version = "10.0.13";
+        hash = "sha512-FsGjvbseTDE2wxzyh/gNsjVLGkcoXkRobR/1j6NBX3bjDsaqey2NhKX/6pKImNkkiGtsb+GHMInGN004IkCPTw==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-FVbUgfWSDvntbp51Qp60ChcGEikJ6Fcp1I69metov7xHcyrrwMuYSbFX+LhZLnjHYvxXkWOwPW9ylnl+P1AB0w==";
+        version = "10.0.13";
+        hash = "sha512-GKWEPtmhLGMQh9l0WlN2jfS8vils0LJhtASH5apyZtcz/1l4nUNF76H2KWDAYzp/9jOmXO/Z0eON9SBqE8friQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "10.0.12";
-        hash = "sha512-NKyVpSa5daiHs4SW8bivy3s8WNwZn6JeEDIdoboxuaO1n/031d4gwa4Necn78ZWXj94DTJEYAijfinGVufJEAQ==";
+        version = "10.0.13";
+        hash = "sha512-+InAAsOlLBfH1XQFqvMl+KQ6mEI030werqsddjMxqftciNJucvN+nLh1aQ+5dIxKSN6MLDZ35qTKUwwS6VkeYg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.12";
-        hash = "sha512-OHXVbpQEAm9XwbGgZzxyK1SFNAtpNCLHyeoRj0AwG1HtFzhx7lJYGAgN6CMO4KxhR8VuNS1NqJKVMrOzlZ1oTQ==";
+        version = "10.0.13";
+        hash = "sha512-G5WG/JsgTaqozdSHLFij1Dwi4/OO87itbflthk57/Xxt4xvrnGwm11l3Y1jJJthdT0/pMWNPcdXxCCyw6Ly0Ig==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "10.0.12";
-        hash = "sha512-sRWs2J7l5qn89lBwV6zz7wHA20aOcfoDjY9Vo2ql0IDuryZRkpJi7HK+ZKvvaJGszO4ui63ZZq+kpo+FZRgwCg==";
+        version = "10.0.13";
+        hash = "sha512-Uf4w1PLEnY3s+vnPlQbXSsVeLat1+YMkbhXCujtRpCcVJN5CdSvFeRWvXJ3KRzy3vALWFER6Jpfi0rvFUb7Pcw==";
       })
     ];
   };
@@ -165,416 +165,416 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "10.0.12";
-        hash = "sha512-sjIInStEQYmQTo/tSbcsL/XOqqCe60AuOSUapCp2VMC0QYnk79pRqb5O5hN/rOn54/rRqVDV6KTqRAZZTW4w3g==";
+        version = "10.0.13";
+        hash = "sha512-IXeXEUH2P5wcIXVKDWp1UiKaXKVLFSGINIrx8JXSvM5A5wq+hcskzzjc/2Jb66MNSqqwkmlXuYT9GJ4yizDgWg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "10.0.12";
-        hash = "sha512-hpadurqmVc6QXkeFFDoxBGC5hY7n0wpERoVnq7T1L+ZSASknVTztnTW0phrRKIyBeVQTUNvpOodoVuKTMMKGnQ==";
+        version = "10.0.13";
+        hash = "sha512-eHZriTZ4LguDLJYJ+6/ZjHKNEEQtDD66KjOGSTuFghMkC5GDs+glZfBN0ekTcRKFVcMYKGTyZgzg7/Ok0cIvpA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "10.0.12";
-        hash = "sha512-2loLULCR0o9BHT6z48Egin7qnsFf0DC0VTVq37/twAsQeKe7oFfa3BvtzFpRz8jq3mdPp2xPbtzWnlzzRs7E2g==";
+        version = "10.0.13";
+        hash = "sha512-gXjnZz62FwTvKjJLMOAEGKks7yQ1yv/oFYn5iQiPj5r8KcFH/vjgqyicni+V2dMQ14spzuqv6qAtBGBiM0JA9A==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-BQt9ree08qIUR8pirirmaMEGzftCSzcvyed+1pYucDlVdjS9X9s20dJkMmSbi3MfHgwc8aHyw5B7DxniHQ09dw==";
+        version = "10.0.13";
+        hash = "sha512-OsD1O1kHfKRZZHlGb+6xgiiR0ibruR1PnAnnlOWU3atDzW5PvhFKBVjpsyGxW7laqGXIzf7pM1+tldUArhhesg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "10.0.12";
-        hash = "sha512-dbD+IapL9884XPBNGdfP7XXvpWkwE0MiMZ0DhMJ4P4aOG4y4l8P+t9i3vsrnQYYkB6D5n05AQgMNuj3WNKVG/Q==";
+        version = "10.0.13";
+        hash = "sha512-HYI8e+pTqFO1vstW95B8u/NV9kjxH03kicf0Hnlh+/2JZDfCFEFm/4QMcK0SYpZiToTzsouhiAkOr+1l2FAwLg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "10.0.12";
-        hash = "sha512-qUics32CIS7BxSac3U+LlxOaaIRDtSuwjUARAS1ZPoLmhETD4Z5FpEE1GQxzKqhlK7IId0V9HuaU6PCWFFw6OQ==";
+        version = "10.0.13";
+        hash = "sha512-eVv6CPHngsyet0EQLuXxXa/R4OLyZfEd2M5eNPMO3lHuqaCmAneyrmuQLxOgcOf7cLEHgBichXeePqx6C75/4A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "10.0.12";
-        hash = "sha512-uEj/w3++nHnuqUu0yVd5Wyd5crjQ9JYGuWRxi8Owki08NaDEv6mM1AwPGkp6+eYibpdSNQ0NPwGU2GJXo0PJ6Q==";
+        version = "10.0.13";
+        hash = "sha512-HN9rPD3FRQ7HVvHegMmdJp14+V8ce8I5kXbQvUTfLU+tXdaELKg7NlpQRSwbkVIllJ8AB2XEf2v4O4ytWl3wqQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "10.0.12";
-        hash = "sha512-wi7jZfGEVTuajiD5Rx/RL5sGRGcHn5d6UU6o/H6IhexDHlVpaPGt5R6JicIcEEietKAYEatuMMzsSnFI26DIbg==";
+        version = "10.0.13";
+        hash = "sha512-8UR0QzIs/ZA/5SkXoHZiCWJEQvrLQlJlnUJt4gCQx+KDT7cANolKPyX9gsH4E/+9TFdKJs/tfH37soRCwNL9GA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-7YvnFu73g2hgSkc0aLmOJsdoXEDMOuHnRfAJUmcC53kyuQKK1q1YlBACZVF2ssXd5Vr/ayrY3YCKurMe3L1vHg==";
+        version = "10.0.13";
+        hash = "sha512-BRES7qJj0gDnx5zzIzDY4UEkSe7xg5J6JBTYTHUPSwyilRx04NRV/L2545VBpJCz5yr2A5If9tax/dLcgmOXgQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "10.0.12";
-        hash = "sha512-bTd89TZqyCMjjJMK1apRHrvWtEklmalD16xwXEesxjk9nUlZPGQ63QFnHhH9E8GfXKB0jFrznAJogNDYdeef3w==";
+        version = "10.0.13";
+        hash = "sha512-DPs5wInsrAtk3Efh+Ey/Q+jkyPJZ/iWOlgskU7wlYgFV8FLWkw71AcSNxoS9sldWLZF0iza5T5qnzS0OFXNUlw==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "10.0.12";
-        hash = "sha512-M3cZRbtrCjFV1aJ0eA2MbIBe2CB3XO56dkqBoRjIyhAKo3luCzk7AqStyr5u4/7an2/SF+6ejhazWtiAcdTlsA==";
+        version = "10.0.13";
+        hash = "sha512-0/onL7C/TK+A0kkCqMHWU7Ek9Y5xTgzL+Iu3f796T7tGSU+nCNELuAqvgf96Bz+eqE5hWZExam9QHQ1pQhBkIA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "10.0.12";
-        hash = "sha512-toj0lPRN7oDJe02OyTYDBkRW6mUWRn8LeUQWA7o5Rjnbt+7eJUB8ATlwKubVqDYnuOIyAkQMoDwmDC3gdB1yZg==";
+        version = "10.0.13";
+        hash = "sha512-/1GyFapjXBxLallg154odqJBX+H/Y16zeM8S177ERwlBbExuKxhcpqgnFtvOM9y/Dv+j+q7VCcmygZghPtIf/g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "10.0.12";
-        hash = "sha512-FWJ8ixsfc+snzowYyAUlRGHehPjH9xtmLg0owWDV1Ju9dUeZf+OKuBagE+E/flME5Hhx7rObgcSVTXQak/wvGg==";
+        version = "10.0.13";
+        hash = "sha512-/REkglvNhkHTaYq+6/YVY2rjleCzgNhgJ2/7bEvpy+38SyktZh19QmNm0261frVAGv2OWM5CtxO9rK1R6JYx8g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-I5kU7+jw0qfZig9MdvGV4cXNgqb29/CaWZ0XD/ZmQnAw8o6n66abkmguHROuJr6aSK3LIkdnMOdWsizh4S7syg==";
+        version = "10.0.13";
+        hash = "sha512-UtomKpAPXuzPVM6axmBtkimSnOw1XY2fMTp1dUutLZ7XRZKHYIGSyAQLhy9Z85HLwifoY+w1zmN1UPLAGm+slQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "10.0.12";
-        hash = "sha512-mgW2qXcts+ADITMrHQKhSc+OBZq/AjS3z8ERazD6WIr9AxoDwlVIDg+tf1a7f2g6QgQ33ZqFKPOSOTRLKusAoA==";
+        version = "10.0.13";
+        hash = "sha512-sz7bDdmunUmbyKvp6++QQeXRWWZLmNWlGtImV9hK1bDK1sISmNzUsy2yNvtgT6nc0PJ/lYQyhR+u8HhXP8NIIA==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "10.0.12";
-        hash = "sha512-VUseREdbZ7Os1MggOKzVuZgtzpHUmyGo8cLvvv+Mpe7dCJiiZgzMouyy8kWD24kWFzOqldKlpLT44nVv/zjh5Q==";
+        version = "10.0.13";
+        hash = "sha512-qJUudggla9pF7Lu2Slk7ehf/CtRkOo20xA6X3X0SCaeNihP7E54wR2Tt0Qk2d+sTGDtxIcUQM3kyOtwZxrnL1Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "10.0.12";
-        hash = "sha512-6IZ1+8Xwp8NFJTD7+zlOqEn4byoEKi3s37luENSrPWlydNttWVVn2Y7EzZWRyphxuMLRiooW4nBQGQI5j+ohmg==";
+        version = "10.0.13";
+        hash = "sha512-n0qtCo33JMR7lwmeLYsyBq8NBMidxrFsYKCT4oX1djpRMvNurWSFCCGenFOIKVG01U3aY9KGiqiOhxLs79Jyew==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "10.0.12";
-        hash = "sha512-kPTdf2SlIZxC8xYUOsRTWLgdDYXsRTUR0TY6S41mVae23TEPXtNZK5LcgigkVLrAqhCKbWRhoYlXHogOTT4DWw==";
+        version = "10.0.13";
+        hash = "sha512-uFbpX/WQHcEXBamc1KKrFK4TTAzLAgaTdURPK8cwZNnm3FNnw11nB0HeK6RMCFcgkOH7Plaz4HB5JjF7phoxnQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-H4mu1lQqKaPgX8H1v9kcrf5PAzgEtNLSzrv8rD7b3Uc3sGVZm4AkEmbUMqJZBoS58t3YscMdn+8VCRlpeybqQQ==";
+        version = "10.0.13";
+        hash = "sha512-XS/HVpyRbqQuE9Y9YoXicqbFcgGB7tVh88VQLoA2Vhz1pT6K3DGZI7kAWCAu6pwATBYrzSQsSVK1HhHfJb3PxQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "10.0.12";
-        hash = "sha512-57dDOAdArYDhxJ4ehHV17p3xAvQkHPUN/M2iziRcaFtAIW+o5cJvf1LS45pvMbEwCryHYegAnfzqfXFC7JjHJA==";
+        version = "10.0.13";
+        hash = "sha512-F8KZvGile3V9I3PP9IA7u9suOHakrjSJP8OmBoQWzftjXMUnq2wQIWk4RUZHBMP8G6KwGWR1UCtcQgfpY8BlLg==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "10.0.12";
-        hash = "sha512-VWF3xkGqaVW2Qix7De0VzG/oy46M9l2q6i2VDZaD3bP69R0wajH+scwFJ2gQ1oU5lO8l4lrBKAq3kVe0sK249A==";
+        version = "10.0.13";
+        hash = "sha512-yRcefbz+OSAbXQpystuPosO4SHINQyzgWfCoeSTab2l2mHGIBYkZRTwebbHgoun4gJTULR7SYDl9TMOfXCSvwg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "10.0.12";
-        hash = "sha512-pIUIzTMo+8KXEKmzpjiyJQMP1kFyoMtDcfqZIjywVNYFbghICddGVDvX6xNsN2E8FDB6SZZdEYq+vP/JJhVMQA==";
+        version = "10.0.13";
+        hash = "sha512-Si4MeoFcFPN1n6/AMkLWWoiSA0El8qzjb9gpML+VnogO7n1j+isTDhrW9nNHxOQt9KsXq2zq3tfgKHvNMcAAUg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "10.0.12";
-        hash = "sha512-y5h7q/0H3DXd16aSY3o1sR/U4HFwIiFixxLnmFqF3YRcyaZm1CswrSTzN5BZsrMDWP4fRZZirxdDZW3cx6RVYg==";
+        version = "10.0.13";
+        hash = "sha512-7OTjwkb7R72lqa8vClrjZurvygsL8HJwEv279KUKZXR8/RxdMLoRqSzYCDCQB3BUOP18/nk0lBYt10MaMsDDaQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-oRLGX+AlNfAIgUNeD7siFR17gmg8y76LGckZRyvy7GRyK6BwXmqP5qJiAp1MB9yrr8fj3Lc6DoAtdZ0K2epptw==";
+        version = "10.0.13";
+        hash = "sha512-Ut08+QwH68EMIWSOZSKj8ZAH85PYoV2t6Nsl0JBmSto+zDQV1kSJvVUcAOWVhXRWUr3TajEYh1ciay3SsD6coQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "10.0.12";
-        hash = "sha512-QDwSSrv7J5Tj2HV9Hxcf5EsWKyVkiz2nKCf9JeahH4v0owW8VDQFmZDLJogLDvRl9FGG8S0m8qkLl53IorB4Yw==";
+        version = "10.0.13";
+        hash = "sha512-FoVvaC5+klxdSFQ+YqBSb30k0uWSrSOyuNgdQD3OiqbwUWD9472gZ1h9pG2VtgDVW/6pjcRb3lI2OP7h7X1WYA==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "10.0.12";
-        hash = "sha512-YpB1BDncy5q89uAcKo4rKeyZkqTbGdJXQfssRDWdBwhZ8ceLvT+I5xGZdCMjKgEDJhNDsAR5Ik7t6rWYz4X0cw==";
+        version = "10.0.13";
+        hash = "sha512-9F3im1W+wovAJ0sEQdv2z1sm2Jg8JScsatWsXjeNPDGtQHyg/U1U8AkiEJSnUC3GlexbqzU8fQdWXTq7dXDXHg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "10.0.12";
-        hash = "sha512-YIO8tBueBNk9v9H6wxqZ5/QQgmw7HEx2aP09v0JYvbNHylCig+Fsiyu6qJ7Lwz0mw4B1XFYoOkhpa1g6B/s2OQ==";
+        version = "10.0.13";
+        hash = "sha512-ikfCFLtOuYsrW0VHHn7tRflsVENRgljMQQDbU2gKawFmPpp/L/rZeiHQmTBWjkVWNAUBvQWUucWZpxxwPXVHZg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "10.0.12";
-        hash = "sha512-av1ZPsMaKAIDfy1dWgoukHBFSdTToYpvppQRo277+/Q9rjzZLPGxVcwd9H7vlDIKdZEcsBs8XNEnfsMrAQRQdg==";
+        version = "10.0.13";
+        hash = "sha512-sWc2WzjucvCryxDBUDjCph71On8TxzH0BT3q3wJ1yVrRK/AUHx4jW9WjYPO0kA1pnzbI3PhdWgXwI4JndT4dMg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-D4VsjRUP8Lm8E7g1Zk0Hb84Q2H0e3uWxR07t7PpDK+hudWBgBYsb+VUaGbVizv4+ux3eogJPGt0jX8Ml+RnEog==";
+        version = "10.0.13";
+        hash = "sha512-rPy7+J7NX6nAjZpIzacxFfDe5B5LXP6IM8dqrwlLAO5dQGMhXNVbKwru2oAbiJGWrX/dLyzbR5ZkMVaMWdyR3w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "10.0.12";
-        hash = "sha512-KhTMjQCOg0cxbPzpdjRKAaTLdK2GvoXpx2ogsmWDXS8xV5qEUCJKIrI7dpo/ufA7llIEW9N9dMRgHggbSm6GmA==";
+        version = "10.0.13";
+        hash = "sha512-+fcUY71mPmn8arXzGh9MFb+cZkGRxnrfISqwS6uH0BSjRIzdGSuYzuWU6QKVgp9TGKpe4lx/SvsuqqgjRh9Bvw==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "10.0.12";
-        hash = "sha512-yxiNGqHQPwU5ecdxXX8eI07UaQ596TQvydUx8f93p3WF2vJyynw7U9zUK0QspzNix2NzmNxMouUjvXAIO+4BTw==";
+        version = "10.0.13";
+        hash = "sha512-/EFfOaa0F1geXvwzCXiNvGaV6mqdNL7H2sJ6vLQ2mkMxplZKyRXdxRQ+L2CSw5JQPQF1Q+U8IEpM0kLTeTbL8A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "10.0.12";
-        hash = "sha512-2sYBokxR07f7uX4XyVUZkv3B8319NtJfAspf2iauqo/HrrTu7jRx5bayYwwtohdsSi7W5nzHNqjYW/t2UWi33Q==";
+        version = "10.0.13";
+        hash = "sha512-ZKcKUW4IxzzasxS+aitPrc4vkdyPZBhY7A3tZY/yyjU5DuY8YgGciwXUKtO03tIkSKEEYzgcaq5qz7uMcerhFQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "10.0.12";
-        hash = "sha512-8rDt9QoxwXsA6a0tVl9b4fD5my0EZtXvJndCEFESf/H5hSlqvi26RBwfnvyiz3b8wS2pdP8G6H7xqdRJbSVkwg==";
+        version = "10.0.13";
+        hash = "sha512-t1bre8Gyn+Lp1OEm/5dEr3VZGscoFOlY3vWxVfs7OuqLQKKrCYue8Z/hxEPvSEO1u6aI/BObW92rbbC0ajKUqQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-qVxNa/9CgDlX07wRZm2sO0LnR8snfvg1EVlQU3HYmmJritq55a6D3TXTifSmb3G/JSUmwhu0AA+vLrbs8D2AqA==";
+        version = "10.0.13";
+        hash = "sha512-dYJQxse+wV2V4MWcHG7zjf39EWS0GciHpD2JcXJyyEtxgfRmMcOBU+mp+XPIRcH2YyKx1D406fa9jQVzBz2dyg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "10.0.12";
-        hash = "sha512-Qt7NCMotrQFrpukryPBpKeF/AawvptJv+v+c0Q3L29Y/ptFO8nFor+g8xKasWq4XNLL/hT/x+QBC7gacjeiIUQ==";
+        version = "10.0.13";
+        hash = "sha512-w06ziBrKBpaS1G2Z3hM6GDYcBV1O/KRzH//ZS+IgjouMnlJUO2pl1PL3a95UblAywH3DrJHwLy8/yrR6Yu0LFw==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "10.0.12";
-        hash = "sha512-+atcf2Tu2z6hT+MuJQHcHsysHnbw8MS4flOLaPlzhhts6PygqK9g5QDOrSFjOsMoLurbccyr4MxanIP0UEGpkA==";
+        version = "10.0.13";
+        hash = "sha512-Jo4hEcZA/rdEl6NVO5iQDIiujr5Lhai/2SSgOIIsx0CnyCz+rjY3D3S6YlGR1AVbk9x/yLhBXRiPlyXz9n0y2g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "10.0.12";
-        hash = "sha512-YWj0a7N/Le5f90ObETvI/TBH8JhNG/Ke2euy1Cu1b872T2G3FWNOfzNgu1zKoSPuKUPr9qtDL3bDRX2NSw8q8Q==";
+        version = "10.0.13";
+        hash = "sha512-8G0d6zX9i8oThEA8ieZ6RUcIacpCEgja2grvCi4Z0DkWd0rAJFBVlZl/j9mXuGzMXGOawVo0sD4jwvpdlcAOYQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "10.0.12";
-        hash = "sha512-iPpHFMcrH8KdkNomgTAX/T3SoBBTWb9iWVIFhHqFfU4lwXo67QK0JbMA9kG53i1VEYMrdbhQwRzoHyAKF4voBg==";
+        version = "10.0.13";
+        hash = "sha512-FnYzH7x7GcAjBpNDzxabDPO8Vx3BvCSlcgusHolPhOKtHdoL787gCM8UHsEtE+ZW7/dPAAzLG2e4vQ2oJtyBRw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-OaJPz4903ojJr98flHOKo9rVqK8Brb/GJSZBlKkB00Y7MTQRI2JcKShcQnbOPuIhKooG2ydLU5bq7kBAZ1o7/g==";
+        version = "10.0.13";
+        hash = "sha512-vYodKjXjFrgqU6/nRj2GtAZV19+dPwPA9hkzHGqOgET/v+xAvUEJqbIFJfVjmldlVreyo80UDw0fVF/b4/X3vQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "10.0.12";
-        hash = "sha512-EtH/Fy2Vule8tBGJczbLBItkg3RcQc7o0Qg6aRqMWDEXpLc/bDkS4ndZ9bFgo8IKA+IT/MghRJgC7c+V8CEjug==";
+        version = "10.0.13";
+        hash = "sha512-ez525abCViQgUsv5gP8aZWRmBTj+0s+rLdsbBBTf1gY3Q8+c5aSxZMi/UvXCkZkQHsAknzBhefLF4whjQQK4Qg==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "10.0.12";
-        hash = "sha512-PgvTgjE6ic5JQKmBeTmSd8h0RHQvnL89cysBqZ62tf05ZqwD0ZfVnwK2QqQ8mS+Rx2OVQ5YCuVZGdTUC46agtQ==";
+        version = "10.0.13";
+        hash = "sha512-r4TXoY3hD8La7VrNzG0yiUUK8MlFjCnu1+gn5wrfQsbcf8kMfiUcir4rD52+wxGOFXukYGJuYpnLdA/TTDWnQg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "10.0.12";
-        hash = "sha512-gLuDYSIlarcFPsw0e8iTALP+EaJ9mo01z9OjrkZ1+4WiArtkN4v29HXuossmUmvXrwVqt1clL4aCeOiUY55o2A==";
+        version = "10.0.13";
+        hash = "sha512-DCbkCS2T/Xs/jvv1jZo5qPCtmliNWCRH/5rHfPQShHw2Yy9mydpcb3+a2zNK8Rm6X8mucYWBftlySHGVOQUzrg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "10.0.12";
-        hash = "sha512-ucOvZlk4/l8N2NhCRAWrX0DX4/dBFC9UFgZVLAOb40WzokltLBbNYblIpn8tfz7qkWsQhTq08KYa5vwH2kAiPg==";
+        version = "10.0.13";
+        hash = "sha512-5KWhUMEaY212eyln62QhuCyeMK/uXYzi1a+IKf2sfeBnTRJ51r9+pduDYgL9LPj1VollpORWoZcvxSw4kuHxIw==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-w32H2HbDUs4FI74YrL/31i/eJX98WiMA3TSuNPE6bwDv03tVoLxVqZlWCUT4RWx2ap5zIEytd34reusJBQfOxA==";
+        version = "10.0.13";
+        hash = "sha512-uZITxm3gc6ygACd0u+BLq6jTZ4plucdemr8hZLpGtKg8gb8NP3xg0LOUwBvMK50QbzFvWZNeAl9K1AKHtr6V7Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "10.0.12";
-        hash = "sha512-Ap/dFLb0kI/oIoRWGHJXWgjT75F2qBNn8t9cJMT5IO98EN+ae3hA0uMNkPj6p5FVmsRkno60LJXhpZbD7XaYnw==";
+        version = "10.0.13";
+        hash = "sha512-GjdUsgToYNTMe8Wg5uDmsWDNvnsSVPkHlqBxL5ulOYI5ZrJzuq8QV6If60Qv4N+KbbSKRFdUyZ0CS+3fvOmpkA==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "10.0.12";
-        hash = "sha512-n8qSkT3KkkXSpu9UU748wzEbrDwLOJCkOGxY0D/tvWOwUXUbS2qRk5icYG2SukR7+i1eO8YF4sOl+ivbohhRPA==";
+        version = "10.0.13";
+        hash = "sha512-/CWAZtcRgPLHRsHm2p7tB/LGZxLd54fbX1H6XOJI4XF13TrkQ0eSXCW70yHE9pR6hsZcl6a+3XHo52RytkeerQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "10.0.12";
-        hash = "sha512-M8J2D1k24eswYJ/DaJdHYbwzHrcg+gWTv5L58FDG2R1n9nOiJ4MWCrhMFtZzbowCwQBmztbAbM7tN49cuqeFiA==";
+        version = "10.0.13";
+        hash = "sha512-pOsn0cBhrZpyplii9TTHuixb9w0PcnQZzJxa67z7/1BDdGck9ATUVXmO8UUrSnHI63+RepeMgR/Mx7jjV48o6A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "10.0.12";
-        hash = "sha512-Oa/LIiAy6r6+LH+lGjfEkcaw9FZ5ateIhDGXG47vT2icruVFQmA5jOD/r+SRxWWJGzXnOvxnWFo+TEvemVcQ7g==";
+        version = "10.0.13";
+        hash = "sha512-55suoRAIf6dVjOdPhHxIElDa2GBoqVZI70bG4zq+f2pHQbGV6yDvztsXdit4pxc3Ea79X0Kfo78Kncjt9NauIQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-mCKSE0T5AwsX/N3KwIe4LfXAztVtQVPV8AwRqjrw/cmgggmUrDtjqILf+eZSrAXvlTTButP9fh6ppEh/graAhQ==";
+        version = "10.0.13";
+        hash = "sha512-bN46/mHfkhh8zP9R+PmFNU5v/LYEotfG8SRl7yBy3NnHB01ryupAaXSA5cS0aTj+QlGk3hJfiFYl0GFymAYQJQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "10.0.12";
-        hash = "sha512-vFbdHRG0pJh0zBLPpm8BY/oaNT+4TYFY4zbi63eevXrgqkh9ZgvIUEPIM1iaM/NI6mZ0zxv2F0T+GunTgWjpyA==";
+        version = "10.0.13";
+        hash = "sha512-05cbPxBACiyAbBQ5l/OaUfmGDo0lKM4FnODbX1AkrFMs1ZXruYdYb5v8qQmiBypvXpDJQNfE6lA2UXb1ZJHXwA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "10.0.12";
-        hash = "sha512-kUHsEUNQQFHzAByydGNQ8Mv/u80jvNB0mrAPpUBfDU0Czg9AcluUdEx4hW0p26/GovB9A3WVr9T2rM+F+w0G/Q==";
+        version = "10.0.13";
+        hash = "sha512-q7lmoi2Q2CWH/+lsPfvKDkCqq4ImZ3ybOXLzPp/Sw9eCeYmCsywD4gEmvDXlD9KTYE8srwwT3qdA9g7L4TeHEw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "10.0.12";
-        hash = "sha512-4zc+h8W0AFpTHr6D1deA2ULBdniLneiSbSGCxClmcyQxM6l2e+XKaH0QEFvuCg4SVVE7LFgQ9d89Wt6E5MDFwA==";
+        version = "10.0.13";
+        hash = "sha512-J0I5+RB54wnCVSnTTeyi2DnBS3jS/tnpvhgfA0wBNAI6OeOZpiYz+n04NEWiwL5gSNqMvvDBh96V+uJuCmGmhg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "10.0.12";
-        hash = "sha512-8p2Cfiig3XwYVSkURQu1l9LOMO0CgjG57R81Ppae+UpKiKSuPKuaqpseaKKIOiqfPQKkZBZontSe1RT382tuPg==";
+        version = "10.0.13";
+        hash = "sha512-lP1mxyuZRNer4T8F96D5jdjr9UhK3panlJL/0YK+ef8W5qLCfaJBJg3hdutOASlfjM835VVa+jh8+pRh2wyxdA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.12";
-        hash = "sha512-va1ABgoJ2VHN9RAwWiyaIYYbw8ZDTZLgvZKnxyKTx+nhvrr1afgq4nlY2YVBfw05nDaz2QyK8JQFfWqnWKW4CQ==";
+        version = "10.0.13";
+        hash = "sha512-gILZxaHiA9fgxpeojkbhGWHbb+iK7f+FW9D6cvNJ/XbpPb7scKSgp5Zig2RKbhuYYY42D2/+F1tL1SeZ+cMiMA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "10.0.12";
-        hash = "sha512-pmNDOlE6alHD15W943qTdcBLZFuFAK/SxXwdpjYbaJmUD3tcQUoptyR0AW5zm3QJLmpqLnqznVSDTE4QTSZaMQ==";
+        version = "10.0.13";
+        hash = "sha512-msc8G5hwoXmJ/h2NXtikbU11FQroY+hl7Mwc04wct6UciLBUKPJ59zn+Gjd/ciiVbTu+vl5dUurPDkwb8D5bCw==";
       })
     ];
   };
 
 in
 rec {
-  release_10_0 = "10.0.12";
+  release_10_0 = "10.0.13";
 
   aspnetcore_10_0 = buildAspNetCore {
-    version = "10.0.12";
+    version = "10.0.13";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-arm.tar.gz";
-        hash = "sha512-kZ/D+dwhWWpOtgRexTiZTyDrVN+xLu1oc2QbGGrGNSmWEYhLTsgs9S1H39jVtVnHQ9NrcCRkvcXh458iMO1Czw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-arm.tar.gz";
+        hash = "sha512-pb4smGwBytJChSloBHHmsDDxCzEMzWzzg9r9uLl33z/3siHv3seSqsQfCkmG7eDKMBCWLvKgPCxgYy7zvCkzzA==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-arm64.tar.gz";
-        hash = "sha512-m6mIkFeouKg3EJnx/JnGcQtyP9A1mUEYO5pQQLfZ+38DvAa32tEAlp9D+FLaiLbYQ/bHmDyGaRWUYSBDIz8uAg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-arm64.tar.gz";
+        hash = "sha512-f3C/EvcdCUk3C11mga2XAtE/Xx5Hb57I8EVcVkqbaeT8pFXT0gGu+FAP738kRVsnh3IVIjPVo2odt96a+tTtNw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-x64.tar.gz";
-        hash = "sha512-xIn8Op3MhfJPLVLpqBtG/fUa/8ijYNAI29Xjt85SSWmtxKVPVVrRPim4IvWe0crpeFYIy6wigvLJxP2kXCHH0Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-x64.tar.gz";
+        hash = "sha512-eyDUFk8Jfhz2FtgXS2pkvhAObzDcTgKLFuVR6LDIbf8O9CS7S/UtH/DsyjjhAtP6gIFOBsuFoy1u7kw7mXZPeQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-musl-arm.tar.gz";
-        hash = "sha512-zP8m1FlDVRHvVJC/LRi7TiN0V2UA87CWxExkIO6/dyw6zf0EjaINR6zwZf19SZMptQQBaWm5Fx/FC7DGY9h/+A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-musl-arm.tar.gz";
+        hash = "sha512-Uern+DQd/mxRoVQQru9+Pe9hn6sfjOoC8x2CsaColdqALRYXGDXKzxR3rG5RaiRNzV5As32J+G2acVP3zK2/og==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-musl-arm64.tar.gz";
-        hash = "sha512-HQp5ZPSjD00Vx1zDDLDSLm8UcDGvqlO45Btsaz9/hnDcpyCOuUSb+7MGvAl7r9twW4Q//xO31YVMI7dN2YWt/A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-musl-arm64.tar.gz";
+        hash = "sha512-R7NonhxxteuY4ccpvaWDnvPuIRK5XJtsRCSglNd5Lxd+GLaAaEBcPJCmEFyfSBq8wHxnBA3Os0CxJc/4Zs3qEA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-linux-musl-x64.tar.gz";
-        hash = "sha512-Uq7PVBFURQ4JhWQEVSpNW5A2UEctzcXVbj9kWRF+iS/CeZ0uAI//AR8RYTA/QU24636zy2B68OFnIKkbLEvtVA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-musl-x64.tar.gz";
+        hash = "sha512-+mDevIKE0BZ+X3voz65okZIcyrD6go8Cnd5H7qAf5QbZpFiBZSlqd45YzHiZT7EudbAOyghlsdDtjiO+gSST0g==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-osx-arm64.tar.gz";
-        hash = "sha512-vdmi551b2b10muSGlJbqQ1uURFvCyI6fv7qPfljOb3yQGsaIVdbxcOCxjlFPwPopluvPoOcdQW4RotZBboI1IQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-osx-arm64.tar.gz";
+        hash = "sha512-sd2/bERBz0k4AWuDZgZfE5lVHUOgsS5+ay1FNVqVUPTzn2lEzduuPo1pigYhOx+FufjiJNnaqOr1GiBIoGLecg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.12/aspnetcore-runtime-10.0.12-osx-x64.tar.gz";
-        hash = "sha512-rSN0TYzwjYAOYFy+cPaulyhrXH6eInpztrkhPdzUY7VemJo4mHedm5aBFq6cFPddxU4VPgrEVq5wF3TjpLaROw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-osx-x64.tar.gz";
+        hash = "sha512-JB5O4LGnLrAyD1B+lJO9Zv4TMc1XHfz6si2T2KIa5n9SPIgGoXeo3wW0xe4q7eN+JdodwBv/xYKxQ8CLQJ0KYw==";
       };
     };
   };
 
   runtime_10_0 = buildNetRuntime {
-    version = "10.0.12";
+    version = "10.0.13";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-arm.tar.gz";
-        hash = "sha512-4VcijJxpOH4tCxBcxhdejEIS7A5NjZyuK+yI6mnVQB4kqW5/Nr3u1o52X0lAc1tG4S5oa74NQIDeTwErz5V0Pg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-arm.tar.gz";
+        hash = "sha512-sfLEAEwfPmutdEj3JCE9o1QoKzybH8V+LtSO90p0f8n7sjjWgZ5s8epKoXWiTU5Nn2GNYB/4r/xTGxyosY2/iA==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-arm64.tar.gz";
-        hash = "sha512-rB4AkDkQhbpwx0V62qqPbMINwha5s2i0InpCfeJxcI14M4DHuVW3vkiX/ySEn75cO37Byxw4NFpyXemjgSKA6w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-arm64.tar.gz";
+        hash = "sha512-+fCwjn11/5UoMpJQv/5YQYqcHWokZ7x7wZZZt7OF1nxWbbhHfYDqTAh7St6yzAW1HjPsR62Xe5fx7tfNQzvoyA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-x64.tar.gz";
-        hash = "sha512-WDiP3eTxO9cDx6b33vszALF+Qrpf6LylAGb4D2SsdAZiDc37Sswe/3mSdQyMxc/4Np3RLQlzDIqeh2DWAy9/bg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-x64.tar.gz";
+        hash = "sha512-lXTZU2QRBAlBZzXnhCeW+NYUwh10yyXSBKPkz9EbLAXv3xnKibgGllCgT2St0nBZZ9ywS4Zlo216PzCl2MBa/g==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-musl-arm.tar.gz";
-        hash = "sha512-qcdage30x4l1pR8BsaKwUX8I6G/NrHW1OUso8cDRVp5dOWK1+acXk/+SnSxZ5TQAXehAeYQ0+OKqhIbT8bAROA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-musl-arm.tar.gz";
+        hash = "sha512-2OArFCUiDyqAMHK6ByRYccSnfM/ANzsc2YNJKcGGdUBvlFaojXCs+rjr5TQ7uib64DyDZ8W722Q3GqBMT3Pr2A==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-musl-arm64.tar.gz";
-        hash = "sha512-jzaan/hOBrVwuRuvEQONZ1GiI1ABMUdwgPA+Rzu108ddOfO4Olr3lJ74OEaNfhvrRlKc1lRwLk2Y4X40tAOHRA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-musl-arm64.tar.gz";
+        hash = "sha512-c2EiaMp1XrAlG+0XOuA2Fs8Df8h5ZyIEZXfWEwo/J+c53JN+2PZHn35t3WtwNszqfiycjixcG3m9J7FmFYgeRQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-linux-musl-x64.tar.gz";
-        hash = "sha512-ClMvuLkf1+NFikFKg7mwqJBDdPtFnejfipiOgawaxWuPVvaKYoA7d7mv7Vu966wLIapNAAf7xq5pAL5Ik7Tyzw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-musl-x64.tar.gz";
+        hash = "sha512-N5Dcpn4z77GuKwsN0Uyyg0gvNu0gEnDf+gqB3O1baZba58LTzVcjqOj+Ke2hQLSWaLRPOUE/dfjU2rzEgXSYnw==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-osx-arm64.tar.gz";
-        hash = "sha512-0bQiwq/stedBQwWEw+GIfV4PLfMhqA1JL90T2Mf5lXnw278040i8USyydvD4a0ZFQjoDLe1SgIt0q46w178qbQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-osx-arm64.tar.gz";
+        hash = "sha512-M5xbAxtf19ZO3ScxSh0PihMguMYfmsMFwdTNthyUvEOEgoZ87qCdOPxxlNoqBeaoaxZJkqXseT6j1lzM4OprrA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.12/dotnet-runtime-10.0.12-osx-x64.tar.gz";
-        hash = "sha512-xQGTV8nY++MLSeyPga6FvlanhNi0t19HDpMVg8OeCCdzwImzl4WzIncKKYqwhjbGsw5pWiOX/DEQYPc8mHQ7SA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-osx-x64.tar.gz";
+        hash = "sha512-dzz1tjVlxKA0H7VFfzR8ZEAc3HPtE840+ILJlPyMKjEcVumfdkPx0EiQ9KyK4sRSTmBz/VQmDi0+JTjtfJUddA==";
       };
     };
   };
 
   sdk_10_0_4xx = buildNetSdk {
-    version = "10.0.401";
+    version = "10.0.402";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-linux-arm.tar.gz";
-        hash = "sha512-lKilKGLKnw3hB1pGjW5OMHodRGMJip6CZuZpOXCagSsBJuISzOfoxv6uaweNhsi3fgiIFKDjJTHtsNoKHOkMEQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-arm.tar.gz";
+        hash = "sha512-0kBA6B3Rgv4YHHGSEn2C4O/XgwtGSxBXeStsyfDOoeJo52bRv7yzqHok4l6fAUqp9opdE7xxi9FbidR4Z2pxxw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-linux-arm64.tar.gz";
-        hash = "sha512-WKznPO1rQ2B1Rommhr37ijF/TabLi7QW28fQup9H5D48CfXrHxoc+qy9EN+VWNpIgr8qXhldarVqAsH592EC7Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-arm64.tar.gz";
+        hash = "sha512-24WuhVJyUfuxKQcgrDvzJLsdnup0UW7yke1Lsfj/bsY6F1kzZ/SbRWEV6LJOrW0MLs4oAeUB82ps1ERO0BpJjw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-linux-x64.tar.gz";
-        hash = "sha512-Uci5ma+ejdmZjJ7cWUThmpB4iGIGis04aU4JiIkFTOjCPU8MXMz6Fr8YfQRFYjWeXuaan4rQu+kTupAxH7ziWw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-x64.tar.gz";
+        hash = "sha512-GQSpjdots0uni6PE+xsiRFUymvkcNB2DVHhDwYOeESsErmme6S+iRJqPYiSRlqk4cjB4wMYLn2XIhTnVaHcpwg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-linux-musl-arm.tar.gz";
-        hash = "sha512-TbiKs/MXWoVNxEayDQLl8lGY0v0U3wasAEAb/S4xGdfauWrgnvmsaFuGp/xTx7GnLympBQV7qz/JOMGAdlSrJQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-musl-arm.tar.gz";
+        hash = "sha512-YdgyMOdK5hPLUxgMQqR/U7kbKg4zP4o+XPsPxrMxjVJ3ISEeBY8MG3zqDGrv/u+6LL9tuyl/de6DTN2nc7CVyw==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-linux-musl-arm64.tar.gz";
-        hash = "sha512-Aeo/C2c+8XRRQHVPkaUA7P038jQtd4mV/0x9+cnUFSEcckwNAu1z2jvPhY6QdPutv28H8AZ7WAcryhyrsxqoiw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-musl-arm64.tar.gz";
+        hash = "sha512-dpBDimT+mbSClLrykZhkMXIE6ZHcPspHiMISnUdAaGkTLuKIgcWIBxYjEJbFpWdDsiqWpXERWp8dEhkKBayjmw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-linux-musl-x64.tar.gz";
-        hash = "sha512-f1Gzn5IGa2lV/fY3ZMeZv6b31jaDiTr4lycGy9i8/125W3hMBvC9SkzUOeItF8df2PUdqZJGxGoxaz6cwIHHoQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-linux-musl-x64.tar.gz";
+        hash = "sha512-QXoQu+2jFSKobteKMGXIc+yP0Z7limLxfSWE1hLboh74MGqoMwuqPke9lVNgXpQ7Sox7jeaVfnUlF7yOQ/+RVA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-osx-arm64.tar.gz";
-        hash = "sha512-afZOsA3ARTmHVcRAsVIiXVRDAaNFoUahboalagxSt8lLLDMVIOl227gh8Y0xkwqvvSW7hZYeNRfgZlQUzgy8/w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-osx-arm64.tar.gz";
+        hash = "sha512-7g03nBROvd727+hR4VFIg9G2lUMNE7P7E+gVP4R24eWserxCwIZoRxqvTXOP82fPUwCYRflNIkuhJv6+dNALdQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.401/dotnet-sdk-10.0.401-osx-x64.tar.gz";
-        hash = "sha512-M0AbSi2oVU4zBttgcuqFadn8xghQnCceCqSznnzEMto2MfFOfh4kRdZ9clUNGM5EqLvSOCp1aGetLtq2scljwA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-osx-x64.tar.gz";
+        hash = "sha512-FijgoHJh9b1U3eNwxTuQy3LwyIZn183jS9Ypl6Kf+PMjEPgeCMhZYqKwIhwFNo3zf7BJCbbxQxspP0Rez4lSkg==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
@@ -583,39 +583,39 @@ rec {
   };
 
   sdk_10_0_1xx = buildNetSdk {
-    version = "10.0.112";
+    version = "10.0.113";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-arm.tar.gz";
-        hash = "sha512-hNUia7Oh4RTHnpaue1rNCaYf8EVb8tRaoYPKtmL57dEYz9yI5Y34qfHC6FjoYjmWG5CPM6fX9ay7LQtyK+nMcA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-arm.tar.gz";
+        hash = "sha512-otvPztV7ZVPz1A/lJsFagWXgzg4hXSxONWHgrcSeYKJcTo2XCrSyXTENG3q994GXmqTQDf2uhGT7NgE5Ax6Q/A==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-arm64.tar.gz";
-        hash = "sha512-KXN4s0fUT2Gf7IaJgyOJTxQWKdwKs7cCXIbwJaejHJjm+odO8sRz5zvXPPNwzOUVTfRxzHj6c0Ird1i06j9cag==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-arm64.tar.gz";
+        hash = "sha512-UTFBQwNFnZdSvvAiyJ7GgbcFluVEVu4cePGKUvuSM/vz/bGLV9AT0THxIfxkPY9H59oBSFJflamCqbdKxYqQEQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-x64.tar.gz";
-        hash = "sha512-GslJ39OSmFXjoQKlsS+EOWenhK0tkR38//ar34Gi54vM8l3cBVVH3gKzYTO/eSqvl/y6jbiqa1KsLgGLhpNdBQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-x64.tar.gz";
+        hash = "sha512-HydG02hO94LEMI4FbnCek2GALgguQBr/N2CGgSUAmoruKAP/PuuHWH3GDHZuXcT5v9YFHGYKhWAsyJLDH3IlbQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-musl-arm.tar.gz";
-        hash = "sha512-WRUKDOHNuTKo1/L2RIjd8BvPNB9itIanbLk0JSjZSGJhp1pypmn03NFxR/ONNIFhN7uCfJHQrIfi008ZtKRr7g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-musl-arm.tar.gz";
+        hash = "sha512-aoAd7VQQotuP5k+iNBrJxHs2lZ9q+1aLz/x3nTeXMg9y4cY6BL/DK4GpAcZuwxvSlKmAt76NrUsIcSrZToXEqQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-musl-arm64.tar.gz";
-        hash = "sha512-SEoePzxFt3qMt6RQ3GgWWZ17H90CKHIM3MwiqQ+dDGYcxdjmS2d6akc0votn9sdfLHgxxvAgRgzr7Xy3zTnZ7w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-musl-arm64.tar.gz";
+        hash = "sha512-JQt6kB0GhWjUJHW535lxtyYpjitm8HoO7oahT/EBl0M1eSB6d6zZPhJMXMFp128IfJrG/1/O0YIQY6o2yNz0pQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-musl-x64.tar.gz";
-        hash = "sha512-UF+jYl73be1P+hJcVsQqjhUC7RiyYq8Kj1wIoaEodsiT5fs0WRPAr+YNuSFnpM4ZIZNfuREIlK/weqavVKfRDQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-musl-x64.tar.gz";
+        hash = "sha512-abZq6gUzmIjurFIyeQZ25NMFwyiBRSwAVIVBzpmCOV+zPnv8IkAHR/bJq7kHCavT9HAkmVPHbaJRLmhVcyxW4w==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-osx-arm64.tar.gz";
-        hash = "sha512-HP4Soa44PuFfpGNsFjDaeGGWPdxNBSLEEtY8kFcOqH0QHmvf973CcD/EKl2c4y5ztUWYQcKZASgnmgrmQglKOA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-osx-arm64.tar.gz";
+        hash = "sha512-H+foO0cDfhdWEVBPCyOKGNlVieFBOiLqRN5D2KW//Cg7mq29WyxN487yQ6xdAWfyx10i5ecZ7OpLnghwfKEFCg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-osx-x64.tar.gz";
-        hash = "sha512-gVez/iSjlD2lfjnaCFxXxDRd1M3vAAWJNbdTzs+AQLsCKkyTaO1BejrVDeG/iVCWQJpL/rrFXUZtW14eqPx1QA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-osx-x64.tar.gz";
+        hash = "sha512-zA0pqFGBhsowA+/pocyb7evJxU3sUVc88go/vpaUvfOEyYZciqBB8qpGkcDr9DHLOHh5bojs0X57v7RrPNI7hQ==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 1b46c81ae2f8..766953b719c9 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -391,6 +391,12 @@ stdenv.mkDerivation {
     # copy the patched script into runtime
     # v10+ does this itself in UpdateEngCommonFiles
     cp src/{arcade,runtime}/eng/common/native/init-compiler.sh
+  ''
+  + lib.optionalString (lib.versionAtLeast version "10.0.402" && lib.versionOlder version "11") ''
+    # https://github.com/dotnet/dotnet/issues/10416
+    substituteInPlace \
+      src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj \
+        --replace-fail ';$(NetMinimum)' ""
   '';
 
   prepFlags = [
