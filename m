From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] dotnetCorePackages.sdk_11_0: 11.0.100-preview.4.26230.115 -> 11.0.100-preview.5.26302.115
Date: Thu, 25 Jun 2026 11:07:59 +0000
Message-ID: <535248.patch.7c51834ff1e0@nixpkgs.nixlore.dev>
In-Reply-To: <535248@nixpkgs.nixlore.dev>
References: <535248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535248/commits/7c51834ff1e0874496e0c7d116ffe85a1c8a72b2
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7affa3ebd17f3fbb8491706fc1ca084e23b4f29b)
---
 .../compilers/dotnet/11.0/bootstrap-sdk.nix   | 156 +++---
 .../compilers/dotnet/11.0/deps.json           |  48 +-
 .../compilers/dotnet/11.0/release-info.json   |   6 +-
 .../compilers/dotnet/11.0/release.json        |  14 +-
 .../compilers/dotnet/11.0/releases.nix        | 460 +++++++++---------
 .../compilers/dotnet/source/vmr.nix           |  12 +-
 6 files changed, 352 insertions(+), 344 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
index e7bba6ecd868..6b179b44a522 100644
--- a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
@@ -11,8 +11,8 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-preview.4.26230.115";
-      hash = "sha512-meGNYQOi8jBpQMo6v49GEUXlmItNKS7Gs/O1NgNkvHXgC7GEARL4R2fQANRB68aDUmv/YJYIsoNe0vEJtpm71Q==";
+      version = "11.0.0-preview.5.26302.115";
+      hash = "sha512-QhvtL8dNIZ8AdqPaAtu/nKWSYIK+6H9A4/W1Ga5kw9T8qx7I+DtGfeNZtFBqos7m1Lub3s0k6Wrg/ZwV05sRaQ==";
     })
   ];
 
@@ -20,89 +20,89 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-XGjNNdP0RYZnULe5XUwjy+xAcy6xJTRbYac+BGVtQgHcSQqMa3aEmjHhdrm5zmrk5viDmNkeVXgFdGbFyrLj4w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-QN3pGDNWhfBszzDgoXtYiN2hvr6+/Orjdm9xcurMMSdqXkopIhFLYxMpfQYUZfh9wlP1YvNpahAMICTbu5HmvQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-dVF+cNdSNW3MUwbaOG1wItkku3TC1NdZ8UAVWXFLpdYjnXsJxa8jKYRWXNKkrhX1vSXTg9WXfVa37chiXnV2zg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-snlURZrRW/mC91Qy8tm0sFaIgVD++NueoA7fjREDcKjR0n8LHOq/oK5U1jskiqIp3gMXdihYP+bxcosq72T0Iw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-WWV0uLwFZ7VKvyPExKN/1zyNn2sZcCW2SDLRrBjm4SOzFKTun0Ry5/h3lsKhJV3W4MIfg0jzz4MkvJCoWUw6SQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-vjaA0BwfcMyiusm+1HbwftBGO6SmnIAUbq/cYf+yxoksl41MYZ0J2VWzAH8S5zHDvP2NpANZmA1mtyjiGjMPhQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-vZJuvUHupp9sQn/elRNlJV48eOnn/ipI/i9Es0iX8/K5G0gwFZM8x23RKCGguD3SixQa920iG9PIILO5vi83uA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-fAV0nf7UM1PEDkt17gk8x7Wkn6PekhbFWHL0RM0HyHFU9dkttI7X5jk0eOLtFWnSuJ6J3Bnw3eRicea/BH0rUQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-GPz+T9ekHDU6Cz77cZAb3j6oTWX6x7MWpQcZODG3oyYIUQDxnZDA4TyHa4oPP1M752AD/04YjDgIbc251UvfFA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-T7uv0WCDDV/TbgoXAGs7ISO8C4XY1W4UUVQHeafncwWYS3UXI45sDQJ1CtTH9iu6dip3laTQP7ulTse4I2hbWQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-ClgjzA3FARuAGy2QzH2W+6piH1ZzTvcNu381tMJ3uG8jtXtDi0xUOUDQspe23cQfLCqN+Qsq/c6y7KKjSIOUTQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-J968HBEwpqUReo6tPY2gFZmbP3QZmh4MjE3YuBG7BOkNlHEooQfK6xFXvGtcCrzNLdXnEoIIJraoFZ6Q5pDYhg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-RWBchG2utMkAYKoensBbDoLWjeOBt3V6d62UAv9SQMlw8AA/SxhITMnYivfhz7+amsl1Fkyno50qMF3Cgdhx8w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-YgboB9ugdS+mgA4ROUGWb3fs8LtksvwJ33YUV8ncVCLgKmP9WLVvshl95XAVNAbPSUmpLaFW01dG6ipAKM6Qlw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-hB544iGw687/lyH7Eef5yG+s6AOkKYct2/tkYKiigyKYCyf+c3PpNEPVDqdSvrUl9dMFZcNF82f1Cd0K5iL0Pg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-M0AMDxwNGXl56MCQJcz+AYlCffC/n5TuFkePhJ6Ku1v4JMQZi6FHPEcOYCbCLiiopPRFurWLYTgViivb9FJaHA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-dG9xTx/svwU/510X5muBgOpnRiE9MseuVW5b6pOOKbFVMFkbBPyFJiE6OA/G5D8wFmLmhWJx7fbwIhx62S03oA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-vxS7OGgyQqbhg2UMM7+SeonVfbciQVO7lwZDjhXEFWs4dp17gR/qtMUFSaZ25Pxp0jEcjrv36fKuHUuwsF/yJQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-6wKUT6orpI8OxuATEeY/w7MUlJjpOD5auqDiQBOnw3Nt7Gp8PogS8w+7KkbuGPPvGXDpv57uKKYb8QvhVS1Mew==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-prq974j2au5K/5wgVTkwPsiycr9hbdP/Lu8exkE041yVpDh3rXiRRkQFzYIE0znuhdKn8ACRauW4+Qc0Vz3P4g==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-KdMP3kQ1v4QY88/NUoViZ3FRhFlZ70J/a47CWQNlcO+JbtJbGaDeQHDaN1UuYzlRoiRMNnrAkP4AeiczXawZ4Q==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-i8LhWYzY4m5VHAGBtticCasPtuEFmSltxE3dA2IFNE0LtAwF8B2KOs6KSjuxBk4ZO4V3//Jz14IuQRP4T+FlZw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-pFT+Pl8REeUeb6k/R6M88ymFnOgT7wyXOm/Xv8NbhEbf+6a3zKujJ4unxHTMaxxOuGg951AuIDL7EJjZSnqmXg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-7Qvf/Oi7eidbLPTaFPZ9QxG3uFylfwrg5IBj2f2IdqWMcLZTMu4yV/VwFuvm8SYcQ3vCvjgtyq84GB+ZPsBQ0g==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-QXceP/hL/OmI996pgqkzK7ewK9F1JpoE50j/TXCMdFeZ9+UIclXPXmReGVVeiaF0vQn98ojHQ/T3Ek52VSXTpw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-E0cyuRwIE/c9NAvye3jEE/6zX99AhRnVI3Rfo2ESP26bLEtk5+rcFj5ExQ0dM9XWxfVmJZadi5iUWfu28z4KqA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-TNvd7Vtnk2Sa8nGBm43Jpo2OUBI5AUAgxLErUhr0Jx0AjfygLyZXcA+DmQvaV/W21uK5i7gOfPpKjF1ly6VKTw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-SwNidGs5xMNfyl5MZgnP0ZDigKik7c3RlqM/mkDpDUu4uRSU7IWjL21E8hz97tiWCNb2vdyxEjSmZBT3dgH3Ow==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-oFkAx21lC4syl2Om26OXM+M+FSqUtVoN5xct6dV+3Y4XfB4i1wfPlvlgXP4qE2jXnIFKntr6F6xCmmT1N9itVQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-30mHuR2oQoVaX/tK/Emn4fm8BpypjhUGEwwK31P0HB7Maw2HlUytkDY5wVD8XL0BPGMqXvrm6W1z8+u0tC3yRQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-r6mLNLoAxWjp4N2/wnTY8ACedn8AdYX8gY+KcadYqp23lHChy9Av8RD5+dExiMKOrrshr8RcjdnljkqLXq6URw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-arbobGEm7VrH9NcSsBEYrlBBLjU6DWwj7eRJZ+R555uhhQLl2QFMvC2Ml+ZHAZEhGikiZDsnAQv+lBE0OZS2JQ==";
       })
     ];
   };
@@ -111,119 +111,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-ojhvqeG+B2wdOPhDonifLvcPUs1Qqs4RvAkWHB8W+FSEHbEeujpsZPM4stdWhyYfSYgwS4Tdhag31yCKsaGOQg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-Dr+Q6HaY17FkgE+d7pUH32Qg9kTwgQxmkOIJtvGPbW5f2YEJo9fympPpuDle6J2Ugc3FXE50Ps8/mtJWKLEA8w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-gjHdQG7gLRo3dm0CmTGoLsYRuKY3g8Yo1xhGVrvrm3eFaEuBL9mHxt0/qHKY6Qe9glPqa8yI6i495ohmD9+Y4w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-cY83JPcamX+C63hP3JI7ZC2+zCT4Gl/qBSUb7ORrdkmKaTKwf0B+0OLOqrv8lZBZRJNizE6We98qAny3wmHBKA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-h73OQVRs+Ay9kWrhAYpTRn4yMyC8nfA70aZ8/PwFXp9O1/DWZJ1MlTCBmVjx+Sj2LAxxgsd/G/TeyAoXPkIubQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-6AFRIb+J354hGOarw6VQ1pnXS+YT0lW4MHKFsOV/GdBQUqbIuv9YLADWMtICNk18kqjzrwOKimG/Dkn14KSiEA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-rONsf1CL1LudPVWGETZGgpj24qCwk2EAWnqWz/7j0O8See6scf8qIq6UW7l8GbDite7Tk/lxdviasIc0uGgf/A==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-kKd/sxnzRZuFFR1a/dmUzJ499/u3LcJL5tZJKMuqPAZ5XZyCoHyscNYvIFL7R8PA2v4DKLI8wZM7Obbe7qMoLQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-rTyL3lw2ZL1vpbsSzptP4qLDiIJtolSB3oszZKkAcVSxTvP0Bq9a0tgod+TUkmX23TiB3mL1VyqyXVF8NR1KRg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-7WM98tSzleNfsYOdLvpc2rfGoa84zMBkniev7OZj8ncLtiBoil5Qx94CUJbRxbQFZW8j3SJBSg9s8mOhpHYg1A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-sT0KbIvmMRU0RaAKq44xzTIbva+egNuCzau5YfYY3Pliu1amV1RHnzO91zKQuAMTmSw2IwQyhZBCOmF8R9ABBA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-gx+7kVwc8ss60jqk/z1t1YEbyCgjejVy+f4CX5uZLbOCYgqTuY2Yhyp+A3kSvlzXT9dYgRGQsR09tmldG16LYg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-dQjz4BoZVg0FgRIJlASPN+xFYNFEQgMOyZBCfy3WnQQ25sWvO3EY/0ghcrz63NGOOf4pZzhv+ORmfNHOZf9/CQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-CpGRxZBZl/LNFIe11nzjykXJSGIbLWoZGCOn65IC0NhjvfmrTxk+TzfqkeodBNf+kJvqW2hTL1lTreqQbOvKrw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-+R4FLjcOxf6eLSu63UZE3HmUjIW7CH06cvmKzGcQJqq5OGCNK8JvUsFE8/3e+Hkc2kh0xE9tseS+OMJgYtoYOw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-QDozJWDVUn7rVBDvivPwTdFdhxEKNVhJzZaz4HSJyemWznHnn748eBLmix3+oBB2/PCz/IOs65NjNHmxDskEzg==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-preview.4";
+  release_11_0 = "11.0.0-preview.5";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-preview.4.26230.115";
+    version = "11.0.0-preview.5.26302.115";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
-        hash = "sha512-Xnv3UDshBlV7bia+agcdU+kXvwQJckJsnJIk0DGSTCRMC8ssqPZ9AZTxsJnmUsKjWEoNk4rBlZi9pVjbpOOwOw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-arm64.tar.gz";
+        hash = "sha512-KytVBb87U7MoAXDwzMBaXrcywnhXw1C2r1dxWr9UQu53sGvzGdbQTlki8VCovlJTr1r073koMDuGWit6MQwzTQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
-        hash = "sha512-9lntUC6iwjKd65xK5eM3k/e3O/1ZqkdGH4taGAhI3nWX4LFXpKqNBiebMWPVksY1lC56CYgMiyjKN26CPaFwnQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-x64.tar.gz";
+        hash = "sha512-caC4T47bdh6oE1hx5fZHaFdmI0l663Fkky3AaKbpsa+pvLXHY2If2/B9np9rggIzIWDCXSuXtL//PH4zzISNwg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
-        hash = "sha512-bkBhBnRoQrgJDgVuTui0T22iR4J/PlxaEHz1ztWEUJrTHGP9c0f691Ymwix6fI2D/oAbHX4VDbc12WJnOD6iwg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-osx-arm64.tar.gz";
+        hash = "sha512-3AgtDYs8vbWlQy75/6RU6EOmdU9P2zxCe96PXfr5KojHwjVYMwGKA0m25qcfWcCLdQzOtDqhRiYGXxT2EqVW4g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
-        hash = "sha512-miv7b6QfPXfXnG6DR48Va31ca5cUATA6LrGBu8nVCLCtpRa7aHu4jFDvZbk/XDfYc1AGizl3jY2JZRUvtzxKVw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-osx-x64.tar.gz";
+        hash = "sha512-R5KG27s8O0+D+NHxOwy3s82Ibi18YoZnKtbCwRquAvZlwHSoo8ltAhf4by5TBIxwrk7FZeuy5dx8RpT1HPY0kQ==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-preview.4.26230.115";
+    version = "11.0.0-preview.5.26302.115";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
-        hash = "sha512-NUJukm6vqRHEWXepKakXMhjAeeKiPORE1d+/mzZtVcgOwoXmO0nnG3cdG6CVoPBNDMdn7fu1vKi6LHdiF9dPww==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-arm64.tar.gz";
+        hash = "sha512-YFcHwqNOvDnL47hXQs2MOdcAhAHkJ7Iz9zRJcOM8EpC1Xds871HpiTKjnhb+frMBMtDO4tDGvJLujrhfrmo31w==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
-        hash = "sha512-r0Fq6t+HE8bbEsLQSB9BY9IQRhaQB8lvLJHjtJ0FtgLPXmI5FpbnKpWdkWt/R7loZngjFiLiytd+R57aYawyJg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-x64.tar.gz";
+        hash = "sha512-34Rag66ck4knFYNkK4N0eZDJWOv/n4yAj3oZX7eK8M3y5vmNVeG0K1dmQ+OjpULm99mKI0JQbyFraWBCLz+ZUQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
-        hash = "sha512-nYNE06waXEZk4RLBloKg3w76cAZLNSolUiwLkqDZJ674S4GYcGnouys+9a7E2Cu2wNEzFl+J4mIuDL2BKRnM4A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-osx-arm64.tar.gz";
+        hash = "sha512-llr/5a1kNM9FtraO26ceGqiWB/+Ji+chATkyK4nEIHFyRhyn9tDWMuxPywpU9tXUVBfo9ztemk2dYPsawpR2OA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
-        hash = "sha512-w84K19aT5Ve+wuDnOUl2YmET0xyIpilbeV3sHKkqvNlxGdhT2luU5FqZh1msPDYWRTQt1cfCQuezemsVz/UUgQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-osx-x64.tar.gz";
+        hash = "sha512-eZpF5julkFJoc+TQ5dZ7gXb+2wTXcT55B4YGj66WdP8PC1oUWmRqo1aHvkII+5UJ+a/CqLsbph+RUucZ4DzO4Q==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-preview.4.26230.115";
+    version = "11.0.100-preview.5.26302.115";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-arm64.tar.gz";
-        hash = "sha512-8EiL/RfMnbtTz0OQUF/95Y79KGr42VmfU7bGUpkMcm3Pe7oEmZgqqeLZ/iII9DFm0UXsgKwmOXBHrhePKNDi8w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-arm64.tar.gz";
+        hash = "sha512-f8cw3FmSZRfsxKp2hm58YvUPxzMfCxJ8nXeJOnFpHb5XYmXfX4Qgikz3jmxtF3XNCS2+BcnpxQrwF7s9yUct0A==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-x64.tar.gz";
-        hash = "sha512-9MdFGLyci5Kxj7rimceRaxbY/60PPhdo+3b4w7e0rTh1u4cYriMRCDMk+o1Y1q3PzD5K7Rd/JpQyty57Op3Yrg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-x64.tar.gz";
+        hash = "sha512-nIk0A5iFjm41vbE3eg9cTYgUGp2tNzA2g8d/b9BJi2pLQ1o0h1r6oCEpg2IuyTeyO4sX41OEAfvb8jTSL4npFw==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-arm64.tar.gz";
-        hash = "sha512-ZWgtu/rg941V6lJZhJOeDoAv1sDXINM6G1HQ30gIi94fuHCbU7VCFeZ87yYVmBQNjWD2pwZM8NfopaY5QWp+MA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-osx-arm64.tar.gz";
+        hash = "sha512-eftGDRYp9Rb0y19Yu/TV4u1pkLfeXz8Ru8dfKHEkWzmyxLlthjRkbDADX+vailEF4QCHgHi6L3R1/+sLCCOvGw==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-x64.tar.gz";
-        hash = "sha512-jDZnR7tmeLCGE7ACYI1fK+5dE+yRdziy855ClUfeoXsHP+iQVNYzos8l1y01r0uv6Tqiel9xBuZ1RsgXfViBew==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-osx-x64.tar.gz";
+        hash = "sha512-/4QQgBRJ0nRhFzNV4W9BcGhLbJcGgjRfVwB8/qQ9Ze/VodliuYgW3hmqExn+DKLOdvMLKczi5N367bsxaQSbSg==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/11.0/deps.json b/pkgs/development/compilers/dotnet/11.0/deps.json
index a048ce608ef0..fd9d4ff7c528 100644
--- a/pkgs/development/compilers/dotnet/11.0/deps.json
+++ b/pkgs/development/compilers/dotnet/11.0/deps.json
@@ -1,50 +1,50 @@
 [
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "4530f00e587c4c3b8b3eec16d3ba219e87f971991a9ac7ecce5976d7b0a2ef82",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.linux-arm64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "sha256": "fbb753965a4295e2f4540e3e29924acd22570e45ebf64f31602ba05e6b5644f1",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.linux-arm64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "743e8399b07c29ba7f8aae340ffa5f006b5d7cb0f569caaefc786dd4c11528c3",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.linux-arm64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "sha256": "d75832524f11d1d967cbe8703b6d5a0c75627d5c1c2417c3fc1678e7d537b4b8",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.linux-arm64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   },
   {
-    "hash": "sha256-iOP9XU4XSaQTgQq5AD4+gaewej/U/8/OVa3Y6Htb0aA=",
+    "hash": "sha256-Gbd/DjrbLyAQqkpYjId3ZtV0TaDI1mSrj8vRux8PMfM=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.linux-x64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.linux-x64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   },
   {
-    "hash": "sha256-y/r2HSAmJDYunkj8wNOqcL98spCZT8nnawQPy7aNGhk=",
+    "hash": "sha256-MlgBlhpxvH2sa1+7e3KBkZAi49K01F03TodIaSYSoW0=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILDAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.linux-x64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.linux-x64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "7129d5f82fbac3afae597037d528008adb5b4bf5a8e3afe439a9b9bf53faedd9",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.osx-arm64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "sha256": "2cc49ef0d83e7421172cb4ffce6d1d99a0e3f3ae78dd92cb3a2213c384050277",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.osx-arm64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "15b152fca2277530ce7d4d9d5e87527baf6963a278c6404d4ecf2227b416cc4b",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.osx-arm64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "sha256": "634586b4f35536da5b85517ba6f52021b910ffae2bb3a7a7af6106ce0aaaf777",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.osx-arm64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   },
   {
     "pname": "runtime.osx-x64.Microsoft.NETCore.ILAsm",
-    "sha256": "319db4a348cfa15e00637302a4046f61f18aaeb3a475bf6bd1729a8b3761cbeb",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.osx-x64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "sha256": "0b5d16ef4aa06aa509214e8d7fead36fe4aba4e9e39998b2afeac1e227843f86",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/11.0.0-preview.5.26227.104/runtime.osx-x64.microsoft.netcore.ilasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   },
   {
     "pname": "runtime.osx-x64.Microsoft.NETCore.ILDAsm",
-    "sha256": "b9fae7b4a46ffb37f941a2ac64ca1c6ec5fcaa2bb9049c0d3f0defe9cadef777",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.osx-x64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
-    "version": "11.0.0-preview.4.26210.111"
+    "sha256": "963cc88a210ac1eb8bc0d109c0701b54d8199dac6ee4669774a108531248ae56",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/11.0.0-preview.5.26227.104/runtime.osx-x64.microsoft.netcore.ildasm.11.0.0-preview.5.26227.104.nupkg",
+    "version": "11.0.0-preview.5.26227.104"
   }
 ]
diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
index cab015291ae6..364e0ebfd0d2 100644
--- a/pkgs/development/compilers/dotnet/11.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/11.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-I8HwZN/nXizlwlfK5foKAy1pfz2LdnW7n3RUDSe8CT0=",
-  "artifactsUrl": "https://ci.dot.net/public/source-build/Private.SourceBuilt.Artifacts.11.0.100-preview.4.26210.111.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-OGY/fR5XPv9mPCAN1N7a8ahGLwLV2RWfWgKbEzgzNfA="
+  "tarballHash": "sha256-naM2GWECWn03MCypuY+P9NC1kdmCCi8vgvGD9ckLlRs=",
+  "artifactsUrl": "https://ci.dot.net/public/source-build/Private.SourceBuilt.Artifacts.11.0.100-preview.5.26227.104.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-njjwLoRJv1AGHQCkRtD58KyvNSLQJdHxudtkfFP21VM="
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
index c94dd3dae5f9..da3be28e748f 100644
--- a/pkgs/development/compilers/dotnet/11.0/release.json
+++ b/pkgs/development/compilers/dotnet/11.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "11.0.0-preview.4",
+  "release": "11.0.0-preview.5",
   "channel": "11.0",
-  "tag": "v11.0.100-preview.4.26230.115",
-  "sdkVersion": "11.0.100-preview.4.26230.115",
-  "runtimeVersion": "11.0.0-preview.4.26230.115",
-  "aspNetCoreVersion": "11.0.0-preview.4.26230.115",
+  "tag": "v11.0.100-preview.5.26302.115",
+  "sdkVersion": "11.0.100-preview.5.26302.115",
+  "runtimeVersion": "11.0.0-preview.5.26302.115",
+  "aspNetCoreVersion": "11.0.0-preview.5.26302.115",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "4370ea16341331f045fa9b89cc46e03aed27195c",
-  "officialBuildId": "20260430.15"
+  "sourceVersion": "f7b4c5716faaee8fb8a289aed29118cad955c45f",
+  "officialBuildId": "20260602.15"
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
index 4f22e021ba72..f526b2ead21e 100644
--- a/pkgs/development/compilers/dotnet/11.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/11.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "11.0.0-preview.4.26230.115";
-      hash = "sha512-sOvB52dgtuR3sLYyb3Cg+B4FpmP1vCMrB0cxHjzkzPF8GsHlM0hBKPUIMTx5xAWLzPTIPU4xZJPaC9cxjBJw/Q==";
+      version = "11.0.0-preview.5.26302.115";
+      hash = "sha512-LkRNU1kmkd6i1FNom4LfNnYhW08c898zFi3orZq8YDXLs4XXXChu+7GMWpB3tq4MKSOaPia7Li6QY12NhhS+ag==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "11.0.0-preview.4.26230.115";
-      hash = "sha512-67Ggrr60W8GnuJxQ4MYUF5nDObgervVRN1+A7sqecLiT33U2HdttI8yIgiGJz+odecPfNkqs8ZTPWCibG7UDHg==";
+      version = "11.0.0-preview.5.26302.115";
+      hash = "sha512-YSSBuR4vqWMxf4IFoRaKKjzCJMAd91QX+QEOSDxcA7wP+5HMsvxy/T1OxDPG4vpUbm3JeDYMPqGtM3ugnX0JfA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "11.0.0-preview.4.26230.115";
-      hash = "sha512-YFqrYZgZPiCPFX8ShZgkUCaZRZRFpYQ1s2nW5viVgP4oC79/L375dGneVzZjyocUXaG/7njL76xQSGfTXvbwIw==";
+      version = "11.0.0-preview.5.26302.115";
+      hash = "sha512-KsSEt7ULQEaUMTVt5JclATUwElnlTnm4GUFMHwW62QgmVic14HLPY9q/MozQfD6dOeXNoHTMm9IGs4gzR0b0xg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "11.0.0-preview.4.26230.115";
-      hash = "sha512-XM1tVxzTTHMdrcbgFitjppxsnwz8rtxsEfPa/cqwr31GJAqYv2cdjIr601wFqza7C9MJ6j/MG/hMSKDDZPqQ7g==";
+      version = "11.0.0-preview.5.26302.115";
+      hash = "sha512-16anh5wbcRpV0Dm2nZHURKka5JSL1VjMIlG4xD2NwYfXaI4ZSUknKttRhjH1TE1V70+d/XbwgbAfmCI7GNLK6A==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "11.0.0-preview.4.26230.115";
-      hash = "sha512-jejVFlJnx0gE8UxlyHQ0qwwyAcbM4IfFIWUvFNUWoBiY7AOsShBGY21PSZE48zPcbH3Bs2ZouDKPqvv8+T3Anw==";
+      version = "11.0.0-preview.5.26302.115";
+      hash = "sha512-m/2/rJ+WvjDz6HkvZ68YnM0dyPJxlZ6uQ633a8hZE2e8zJB3xmDPcqLNmXFSfJ5xxLp9auDJM/t50OTxaJvAeA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-preview.4.26230.115";
-      hash = "sha512-meGNYQOi8jBpQMo6v49GEUXlmItNKS7Gs/O1NgNkvHXgC7GEARL4R2fQANRB68aDUmv/YJYIsoNe0vEJtpm71Q==";
+      version = "11.0.0-preview.5.26302.115";
+      hash = "sha512-QhvtL8dNIZ8AdqPaAtu/nKWSYIK+6H9A4/W1Ga5kw9T8qx7I+DtGfeNZtFBqos7m1Lub3s0k6Wrg/ZwV05sRaQ==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-GnW/iB7yW2FucToowyrsEKsAocgYcrF0WJ9kve/zqGN+Ale6BRssGYB2QcdNnEGJgnDNZjaiZZiDKuu84C9Fxg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-dcsOs6D/588d9HAjKTyuQ0Fh73Za+NhstgALb9gT2Jw1xMK8Di74NzEp7tA10oEEMnI/UpoH9yxY/jLGw4+BCg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-XGjNNdP0RYZnULe5XUwjy+xAcy6xJTRbYac+BGVtQgHcSQqMa3aEmjHhdrm5zmrk5viDmNkeVXgFdGbFyrLj4w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-QN3pGDNWhfBszzDgoXtYiN2hvr6+/Orjdm9xcurMMSdqXkopIhFLYxMpfQYUZfh9wlP1YvNpahAMICTbu5HmvQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-vZJuvUHupp9sQn/elRNlJV48eOnn/ipI/i9Es0iX8/K5G0gwFZM8x23RKCGguD3SixQa920iG9PIILO5vi83uA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-fAV0nf7UM1PEDkt17gk8x7Wkn6PekhbFWHL0RM0HyHFU9dkttI7X5jk0eOLtFWnSuJ6J3Bnw3eRicea/BH0rUQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-GPz+T9ekHDU6Cz77cZAb3j6oTWX6x7MWpQcZODG3oyYIUQDxnZDA4TyHa4oPP1M752AD/04YjDgIbc251UvfFA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-T7uv0WCDDV/TbgoXAGs7ISO8C4XY1W4UUVQHeafncwWYS3UXI45sDQJ1CtTH9iu6dip3laTQP7ulTse4I2hbWQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-hB544iGw687/lyH7Eef5yG+s6AOkKYct2/tkYKiigyKYCyf+c3PpNEPVDqdSvrUl9dMFZcNF82f1Cd0K5iL0Pg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-M0AMDxwNGXl56MCQJcz+AYlCffC/n5TuFkePhJ6Ku1v4JMQZi6FHPEcOYCbCLiiopPRFurWLYTgViivb9FJaHA==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-QAIBcV6Pdw2C5aRfzdEFlqhtSOhYZEWfI7Kc50luQxyoc7AlFXvVR+emuhfG0FZb48IJK4k6AUuZegZn5jVnzg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-JrNbcJtQxqX61ymadWhFiifKJjzaHJmkCLZxGSXvn0nSLYHlQvoQ0U/s/oQJVZkj7mvCGEu5dMt7aYGrIxW4Xw==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-RBN5UyUj/R9+yDfLa9z80yzFkJdaOAczFbHtJfyvbc6qSTiNb7IWnxh0atAdy5EIw1XNpv9X/yNQvPCyjjR9tw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-OQo8B4KDnpOti5f6gPve358oJ8t2vJu6nvuaMfQKAel3xN+Iw3qq7YTpxQR94H4wU24UjzAQUMZYNcnTTifoyQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-7Qp2BYtuMoqy6KCvpoqzBQKbJqury4bcmhZ5XTD97tsgfq4rlImaqc1FpGP7YwCDiEJ/uTYyP0kPtQ6yRy1UqQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-WtcOQwXszVhXI3T6QBtNzUJXCFPxA3vVrdpoCwteuFnPBtJpB0+o7EwJ9qnqBH1lJ5HumjGMHPaQFX9a7XL6Lg==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-6xK9SCyRm9XfrITszhNNemAVhED/PqiYLJQ8Dj0MNdWGt0mfOiMCeyQzxYjYymI7QZFXtOs5HUBqIdH8d6Tdtw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-vjdFZLJMKJCH8sowcrHuhzctfoFECZVy/R+A6tL6O8vRwCAu0mOU9TU5vlNORsz4PP0gdlY8/DySILLUGZPSGg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-wE2OCXdw9GzYMK3YKEwwfonKATspPbQ3uTvxIqOxZRNa7x8irEJE7mtFU18NmgbIqWDkUGlwTjS9Ery4pJZL6A==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-hfRqLXy/WiqYsBZ93E1oqKB2WQHbntY1ldMf15nEpVCQGNHcVtcQj16VEwBZioBKkiudBlOHenkHIAVLXLFGpA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-dG9xTx/svwU/510X5muBgOpnRiE9MseuVW5b6pOOKbFVMFkbBPyFJiE6OA/G5D8wFmLmhWJx7fbwIhx62S03oA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-vxS7OGgyQqbhg2UMM7+SeonVfbciQVO7lwZDjhXEFWs4dp17gR/qtMUFSaZ25Pxp0jEcjrv36fKuHUuwsF/yJQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-pFT+Pl8REeUeb6k/R6M88ymFnOgT7wyXOm/Xv8NbhEbf+6a3zKujJ4unxHTMaxxOuGg951AuIDL7EJjZSnqmXg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-7Qvf/Oi7eidbLPTaFPZ9QxG3uFylfwrg5IBj2f2IdqWMcLZTMu4yV/VwFuvm8SYcQ3vCvjgtyq84GB+ZPsBQ0g==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-QXceP/hL/OmI996pgqkzK7ewK9F1JpoE50j/TXCMdFeZ9+UIclXPXmReGVVeiaF0vQn98ojHQ/T3Ek52VSXTpw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-E0cyuRwIE/c9NAvye3jEE/6zX99AhRnVI3Rfo2ESP26bLEtk5+rcFj5ExQ0dM9XWxfVmJZadi5iUWfu28z4KqA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-r6mLNLoAxWjp4N2/wnTY8ACedn8AdYX8gY+KcadYqp23lHChy9Av8RD5+dExiMKOrrshr8RcjdnljkqLXq6URw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-arbobGEm7VrH9NcSsBEYrlBBLjU6DWwj7eRJZ+R555uhhQLl2QFMvC2Ml+ZHAZEhGikiZDsnAQv+lBE0OZS2JQ==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-KkHwIjKHdnFALQkRT3Tx7jC682rR7u4btTVExc4aTy1kQnMIgu5spw/OrOMtkJBJagIK8RY33AvI8vQyWa3tIA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-Xr+z+RxQsWtjMzXbDPKVugBOUzLjMBI5oBR4by7og5A9Cq1AMbdyLRwBZbDaNq/MCyJoY5Udt6I3ysd6xtysWA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-YLf0gAaQe3CTcFXbvGVo3Q/ycg9XLBfJawq4sr4sH9rMOhB+ffqfD7uRpltwUW3Pmnj4ATmrvDiGIk4rwAevDQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-i0ez+ApppwM+d7Uivo8qrsM9yEuAeqY5LkzSGObQ1JlkTKpt4CUAurJ4tDXaC9sh1NvCSFaHihn5H3sMrnWdYQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-2/mVvnQZSbDH8gU6RJsLvoaznvJ6bGowIp+e7Z5RTHANbXvimkUjNGDE40XxqzdNOi41yLcbkNXBI3mpTsVF7Q==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-65dRr1sz42wZhAZq2/ksspndEiefcWlh+52ofZgjnsaBPOWmN1JaiNsqTqDOT+UxqErGdD902TNUxYIs0kvNKA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-liFPUkGA9K7bBR8aux92w5OeccS0ugLWQEAyImL/1aMNvDm8omiWrWB5aktSsPao6HBf+lEasH9ZpO6gxH9yNA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-kZdCpYdvpTNFdaTjWCz5Lk1GIX3l7xR95MSJXsPiHvqXz1lo9EIo38hft/+dtXnmVa8SFeeEOAV3Y6fkY9IIzg==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-igBz1OJcF0CQiRWyaOIftIcfCvveuUKtx5erFFTGItdfXVszXxb0/UQRgyXsVVMHLKC+6fJeJ1ClTr6GNzKiqw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-kAOGTUlXJ1BYYjk6Sa7t/5u7NCT73BRFQIXPqZu2Cf4xoHmFJWwDa3XUqDotk/HiIAeUBevEeFb7n1L1rAN79Q==";
       })
     ];
   };
@@ -165,452 +165,452 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-Lmv5+83ANACntwvRW15mTPxiPdVK5TMUFR3iKqWCsMKHr1JdPA5JB01zU1NPzsCzO9rDR3XKFtP5lAHseu/jNg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-47xQznxIkU+o7NTX7mrMBeHKx1PX0M0zaGaA6nMAMWlyMsMupblv549gr0ar177OuREAIFbiAZ12f/PicbSihw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-BJxyXvEZouZveaWlMFoKg3kG8kDQ3evWkV4Mhzgvz9M+JEwviL0qofWvcprIfTbiUNt6OBexOe0LqVL1DoaQSg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-XxClKbq2h9n0o2pnLI2pbcMWmHbYfml7hFNdYnjFxZEiSEm9MTMqRU8ECX48tHkG1Dzg/cQ/PWKorzoc+/ZCfg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-CeKSyD+qYscT9uOuPJeXzsQqO8wdOKPjsr6TRI0uD3OXeKfZ++QBywKJfzYMIn5qNNbrKIxoc1+lhVZqMCpdaw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-UU81g4YFW2Q6MLv4DXFV0C1zhAc1cqttqAtFGvFvtZKwlYYw4SZ2VKdOp8ySPHvNOUGUMqDEFa3XRl6dXew6RA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-It0pLBD0rzrGlgf4BsweinDCNnZCsu1KKtmN2cbaZVqA3JB6i/m2SCnrww/plwR7GqZrUPoE7fpBXAoVM1/2YA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-niEn2TTTgyK2ubSdGIFkRCmE0Lb0I7jQY9Baxwomyfq/vwyCUZAzY0QoLrEodIBP+O6aBDazREl376hlpJDJww==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-6qfPYTR9CQpK/6o9+e8Kv8lfnVFYTY7x+PAnvU00+nfSTPnBLjmqZaWwP5O6DIqPj6F8U/651w9lnN1uitISaQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-frShD1p4WRxFM4n9Deo56CxxJcRTu4qX1GIQsqdYn+xGZGOV/lNEzYESwD+CklVMVQEmxwGJunguZMDjz0qvUg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-ojhvqeG+B2wdOPhDonifLvcPUs1Qqs4RvAkWHB8W+FSEHbEeujpsZPM4stdWhyYfSYgwS4Tdhag31yCKsaGOQg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-Dr+Q6HaY17FkgE+d7pUH32Qg9kTwgQxmkOIJtvGPbW5f2YEJo9fympPpuDle6J2Ugc3FXE50Ps8/mtJWKLEA8w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-YbzTyrcsd3hAuKfnzJWpshM0aafXYVMYYoWMLzD0OKXFHurQL1beIRCdzn3QWJFc7PYu5opN8KKcBWuYiroNdg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-Ew9Q+zX9icR30U4YemTwv232VgSIWgOCef9UstQMK0e5DM4MdxtWqms4Tl3zgLGUBJ09ODCsjk08ZuSR3cd4gQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-gjHdQG7gLRo3dm0CmTGoLsYRuKY3g8Yo1xhGVrvrm3eFaEuBL9mHxt0/qHKY6Qe9glPqa8yI6i495ohmD9+Y4w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-cY83JPcamX+C63hP3JI7ZC2+zCT4Gl/qBSUb7ORrdkmKaTKwf0B+0OLOqrv8lZBZRJNizE6We98qAny3wmHBKA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-22zDOId553j1wLn1C6+WYM9NYOpsnhd3t4TAf9PmvjVXrue6UF/epzSR29AYQSFHUHcYXu36lskCxIcWxZ7diw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-TNHJdgdKyQKZm5wg08b42hzDLsVDKRXV/gADPUQROtlp8ZQw6qCZixVkWSq9J50XmgN1dX4qU2cIsQzLZ9nQfA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-LG+VKRVjQ7iZlR3ho7/1eZVZ2qiJYoE0HdR2EApvPHY34ppK27+mAUsRqcADzvmRSutGEKzVqAbZh9b5WY/8KQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-wzJQfYVF85C3PWtUegOKOe3HVE87LlcX0rN/7y2n/G5iixxC0SmuUij1ea2b9M2au2VuI7lTrOShkMlraUvgXA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-h73OQVRs+Ay9kWrhAYpTRn4yMyC8nfA70aZ8/PwFXp9O1/DWZJ1MlTCBmVjx+Sj2LAxxgsd/G/TeyAoXPkIubQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-6AFRIb+J354hGOarw6VQ1pnXS+YT0lW4MHKFsOV/GdBQUqbIuv9YLADWMtICNk18kqjzrwOKimG/Dkn14KSiEA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-4xPcgSqKvOTxIdDI13lLD1VRLx0NmkLypyo5D/JiwE+2kAeHQ8UkePaUl7DvKY/lBfUPZe1kTXfg3SAGixa05A==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-YH6nWs2t/qmUttuKG6vs+AD1Zi9tvbaMtSAspA3LGb1ss1tNkNSX9BZ8GQcHi8yK33L1ErULxujezE+Jlq6F8w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-rONsf1CL1LudPVWGETZGgpj24qCwk2EAWnqWz/7j0O8See6scf8qIq6UW7l8GbDite7Tk/lxdviasIc0uGgf/A==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-kKd/sxnzRZuFFR1a/dmUzJ499/u3LcJL5tZJKMuqPAZ5XZyCoHyscNYvIFL7R8PA2v4DKLI8wZM7Obbe7qMoLQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-d0F3uDzq3Ryg/aHBa1nQ77YgW685Z02u225+r4LIROdY1jxU7WGNu21XnWGEkqmweIfPesmY0ID8M8JJM+iiRg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-QPDQRCpjJCpYLzndx+9MzWEYHxQm2ZB6CQOb6LO+//bOKgMg7SuAUiGdl5xyhuX/Luq+UeleFLvyetc6aFcqdw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-q72+P/5K/etIJ7i44gfUlVZ8HdDLQmZM3jpUB4g99j//go9aoCG8SoejTvK4+ADG+K5yIUTKokQxHgpQ6GnZLQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-b5Npf6yAU6RHtAlY4voHkqaCsrDHifFpca359TA2Y79aYZmblPZwR24XQreurUsQi0Avy93ovXwdEk60C5ZSdg==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-P2++Mp5MRKsbdEz0ASwZBTgNxGIkpqw4ZUtkLmtrgYBssE3k9zAXmWym7Cxxh/tNMLjts0pW4GmAlUOF88Fezw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-842ypnFU2jDI+5E4jc5fE7Nocleh27X7POVOW8NVAGJFxHZPIkaRmyOV1bc7Pjb29fxeXvBDSlVYjRMvQFB4qw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-/DENzVfc/S4AQR3uzbfjOaKlCnFuc6VSfJ+6gn6gOvLBaJUZkY8AFk23wy3EG+pWoRG3vOw5JTcSmdfy4wLZlg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-/QJQLd+YM0whp6moD75Ka6YKbmq3o78xU2d3jfGoyKOqfNvlxoyQPqWIoXonhm5JwxBvaYJgNOsaM64JXeytpg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-ffSHBDXQWHJgdwVr/RXGN14oWzi8/X3SHBInJ3R7manAbvYIZci/4I/27AgKgClpeeEbVhvQLLGGsg3gwwUw9g==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-F7A1NW1qoZbAjDZXvEzP8zWUPpIAu4+Pq+5p7cyP5QpRj1vc9nc1N3tRlrUQF7QnwiIxzLWEl8IXycmvGrt3XQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-MApSYkGqzNYA5S52PAqJ+ZHy2re/aXG40VILlRDHR+iPW2dsbkIYnU+lr9yNJzHR5R5QWabkGFayMv6S1/3G9Q==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-7XlpOW9w8z5uJDlydfXWXSfCpbd3QDxYU6fqGbjPHIOWlD+xM5k8NW7NSIQhrMt1yERK0lFynn1euaigmYOBhQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-3g+TIZdlRu0q8LysEyMfysFgwdl64/7PlJm4sJtpPTeuj/H9p/5jjNv2ZWSC6aeS1GvLkNiTx1uvi8goegnIHA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-CMCcK/N4kq3KH5k/XeVzk6Hp38WvTFtKo6/pxmbihbOz2GiWe5jxAgHqsT5GC31nd83nFKUNyFIERFuMs0ZvXw==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-lq9MTTn6lEggJ8mDssvdPHv+ucCoiIRWsHnG08vd3awZRz7hYDGR316ErjMNuMR4zHXZbV/RGaR43piBuL2YGA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-kfOT+cK+Bn/NI3gg2n6osjWCzyANfbkqSty2jqjPRE2nwvAi2qECZwPEIwQzORVZpUZwPALiI+J2me2Ka+EIWg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-9/vesepyIPjLIY0LbP8DLAt1S/UKFPEihEIj22IRRPIRw61uHqtPXDloV/q5Hkq+JzEvM0NEdC2+K7mhWv5NCw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-BlinsBWGXyaf/N96derK9RJ2qeu4F/GdNlpOc+csxMAzYKPXLbiXI3gIPQH/Rx6u7JDGzqIySCuorySTSLA4Cg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-9Uq4uGjV5JxSB8VxQq5gxCGkUpcxPb1o/Aj8m3RYj4xbUIh/aDSor31rzeUj55CoVcn/Kf7ohEjdEHJ5ql05MA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-pT9M9Dfi5ZMUkfw/dLvJKgpFljvC/HJt6t/tsK9PCpZNaTYJ2IAVW3lZeZjC1GCmgYC1yljsfRwgrykGk72Gmw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-HmujtEOwQ8rUdz5IA6lKobfdkeTQk4NBpH3WF4JmCzQiJ7q+FbOntqK3TMp0jofm0ARbH1k0N9NKj1tOIPfs/g==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-l2WkyuvhPAOycC03QAxY1LiLuPXQ0+AXDFaIdqyaXCB3JZ3T6+0v2Tk339zMj+xesvrK/IALrusTusCI8hbVEA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-4XTkXjSpxSmfsAq4bDHhSR7M1njC1ue7f+wcOlS3VXMtA1flkIFgy5Sm90TvmTqcA9HP/a/1mKKFcavqgWsadA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-+o5ZCDbyvrFCF9XQGFMMEXtFZszAsggpq1l26+OKt9k4A4Js0dORW0MEs23aBx+yWCbADTM0df1e3qGuIY53jg==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-0nnJLR+cYzOEufvCsbvVWS5THmeto3QSVRLsqT9acjWqSOsVSME9igsX+rfMTtHwe3AkMAI/hv1KA5ibVX7f3Q==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-juedEPxXqrLoppfMScKFHG9YAm9R1ieCtIndfXXqfi4qdSNGaeh9jRh4cGeCyDTfZmQfZqcOLB3RfYQzVSOCNA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-fpPf42QaeHZvxz/UUKK9qxh/+X5aa+t2T1nLQ/BauV/oLIB/SFGJBMjATI1W1eWny42ecTSc7Gv9/kf9jA00zg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-NwLRLw0JQYLsk4oCdb2vg7mwP4VETZZ1nlPqHkLWTweJc6ARaGsVQLFq/HVyY6T53+VgjcQhsL8T4af5CSAyQw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-7evuz2vNT26QtSOrb6cQox0Wt0flHz2Wh5gM184coNP5jSO6QovK+DndSubspM16rV4HwCwC3QF7J+zaZoIIGg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-dhiwitI6LdiQzgT6Pvw8xPqWKvBntOlO3pdegptEUnvuRvZ1U6ozMjfqYhFouHPHI4TGvjrEfXI9EW0VL4KQbA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-h0tHbJU0x63+AnO9cCbqhNSTlOMk3dLiFAHphyDtkNftCvWgeET2rMX1zXQBWQwz5FntPmG7dSIEWg4Ut8rGYw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-6t0FIDuT+z1lN+odmKMz9PUnXewSIu1yTrO58D/fAHLMWYcYJAVkFhckB7XignlJJMO1glX5Cx8e+VeK4KGw+A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-sTsPSr842hTtq2C/MKQS042QOBcGIqK/PwNiFxjtaqSOfTRL19wkJSVs/EU5t58vzvlbKMd8AF6a5k99eZUaIw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-BJegJPSYpQI0aGB9OpiKxNnYXR014Sfet7pH4UTS67wBKm6n7905vZglO2Ywa9mwUSssvYPSX5b5+XqmbL4tcw==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-rTyL3lw2ZL1vpbsSzptP4qLDiIJtolSB3oszZKkAcVSxTvP0Bq9a0tgod+TUkmX23TiB3mL1VyqyXVF8NR1KRg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-7WM98tSzleNfsYOdLvpc2rfGoa84zMBkniev7OZj8ncLtiBoil5Qx94CUJbRxbQFZW8j3SJBSg9s8mOhpHYg1A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-jL9lrxKrSgjqNxETbwOW6hsTqdaRA5o5qkekAtHL6L9u3QeEJpjGJC+c0nUhnYG/eAwZ2WxvQmD67RlIio9dbw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-dDUuS+2sJc9tmVv7N4nNlhVYEOJEWa55UObVQf8WyW4eOZAX45yGbPadUPfHR2TKak4Uc/QX/cgMYlmp4cg9LQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-sT0KbIvmMRU0RaAKq44xzTIbva+egNuCzau5YfYY3Pliu1amV1RHnzO91zKQuAMTmSw2IwQyhZBCOmF8R9ABBA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-gx+7kVwc8ss60jqk/z1t1YEbyCgjejVy+f4CX5uZLbOCYgqTuY2Yhyp+A3kSvlzXT9dYgRGQsR09tmldG16LYg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-mMy4VK39Aa1d5vjyRcB+rjOF3KmtYSbGVqHp2HjaU1ILtyUFPACNbL2wxhh4EeJwsYR3bqO/SjqYoPTTztJpZg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-1w0TVsCXHYh7F1/gw+kKLtCiIMe4UaqG+z/LHZ/BfbduTdfObvduPrCpVdPVxBX3hqVc+fu6P+HSoE1sFkkyDw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-6fAXC5Ei5R7V5vzWTzYldfMSe7vdleh9zjN4SzlY1gFn7DyV93RBHYNtxTK/nK+UsyT0pqNEYuLDrayIxtDnYA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-HzNyLAng3UKdxZQYWRWSl8soP6eEKV/qgsFY1kopm360+a+9o1x4p45DLywWK/VyoIYx1vI/SmwTtJzLD1EhzA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-dQjz4BoZVg0FgRIJlASPN+xFYNFEQgMOyZBCfy3WnQQ25sWvO3EY/0ghcrz63NGOOf4pZzhv+ORmfNHOZf9/CQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-CpGRxZBZl/LNFIe11nzjykXJSGIbLWoZGCOn65IC0NhjvfmrTxk+TzfqkeodBNf+kJvqW2hTL1lTreqQbOvKrw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-X1OVu+khvi00Q5MhUnXtdK0c2qogQh/Z8b823gIqWdnaK07bldBN4OzVnbzIqujBde0zfobtb1UN08lPXympUA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-WZidOMO34FwcS7xhA011/0IM18ogz0S0XJ1GYtdCY/MPV2uoOQYYyNQvovG8ZtB53Pj6uJu+kB50MaHQMTeyDw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-+R4FLjcOxf6eLSu63UZE3HmUjIW7CH06cvmKzGcQJqq5OGCNK8JvUsFE8/3e+Hkc2kh0xE9tseS+OMJgYtoYOw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-QDozJWDVUn7rVBDvivPwTdFdhxEKNVhJzZaz4HSJyemWznHnn748eBLmix3+oBB2/PCz/IOs65NjNHmxDskEzg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-RrFHAtC7aMzZfsR9yplzGghvWgdiWwSe2Z6cYW1eRSH1eaI8IgnTfFhImh/g0WPRSN7NO9jAbculHUD4oN6CLQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-ShfUL3M0QNa/BmXlibiUWFYcPX3PhZ+Ge3647pCwDVbPk7gcg0DWhTiFoU1+Xk92XATYBQdJu0n4r0B7J6vr5g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-55D8bJbUr4+6XaFTAJwxGuXlSEhfWacs9XcTkC62G281Uow/G4vck0fxV7SfiQkBBGHoCojdsnWrYSvlCBJNJQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-ZgyxosAXTjkgsdoHgDbTIiwgQ/7wgsHdIzxKryFRHZfMU40gsCdlpWoRQWPOaRvHhnPpuRxOaQh3PdXBIcp1Bg==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-d8wsGl6/ky+iPXXbt5PI+1G8JX7Bz5ZAcIElHlhiMsM5hzCwnEjGWfgLooRc8TaMPpSB1n+tnqLrvkkiidgOqA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-C7DeoYqRuQHwm//bDKdC4CT7pUStvaKihawt2Or59TANdp52d1fMC+yYOeJQ0mE+6dyJTqHlrBFd1IGl1SanLg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-k8idppU/2PjuWd2tu1XSdu8+LVHh51wvcmoBkfNsi9S25GUc3IDdqbSA1xYujo06i1PKxuZuFc3rereRP6SuHg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-O3pcp2+maNxlf3VblTTdR2NhgTwt+hzzxkE5tZD6DzH/wldYUsCtkDM3SGYG5Ntjg/erSa8XK5KCg/oDA7QOKg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-vrYBDLGltQrZMJWtbvAFQBeYujFs/Brpp+xDZItgOVagbwx05jUefqJrg30PcxjPt098q+pEWk7aLtA/Ty258A==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-D56CcQ4l+iRDxXiwX1D0+2iZQenG16YWN+hU5BXL7GnGnYHX+5kG4ltMAWoegiGmesuFsthopnTQ5UTmtjlTbQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-53kUyhDQiE9I8ZDbtpVxLc6lDUQ6SqMkSUn++jeneKeLdR0Xhx7TnzB+NwLdjOVcWEeBVJViLunqp6Ij4HwsYw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-pn0AyLXyv24JZTnUA2L7Ccmtb0kI2NxINp5pAWP9VseJ3wL5l5KO2uHOwnqsDs0vt1sb67BvMpXcLXvwkgDAAQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-uJ7PTAL7HBslM0w+JvoIRZcVsCDHTEder6FaYchvyhmmU1ilGCbRDZjHMWgHdTt8txG0Pa5bCst39S5nAe6RMw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-XWbZ6W6b5uMxZc6pDphJhyx/YeweP916btxXq3HMFbPh/XFN5ag47p2KBIv2hKtKggknV74tVUtCcwBFIjm1gQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-CNtglGAP/SKABSb4xfF6E0NCIcRyiYcQHcrTcEqTQUwMhBAKQAE6VKI0cSBDxK4KZ4q6kdSMi+U9VqbtEN8A5w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-b0NTYEelY4q6cOzChDhPvX1Y9OeqB4WPDzY4HDmz5PhiBK0hYxFFbhSn1UbM8TRXe9inC28C9wSBf8cj7kGLRw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-D16SlkHg+PLAlOas6xJY+AgrwTtNXZUiiQ63oRhHcpSML1rZy1qhQ48QFxL4JxIIIEKwuEkjdM4sR713v00tng==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-CJ7Ugk1EjhHFGiMSkMv0y1k+GDxUcNG+cC3nT3Lz8Pc1jqajTS2r2uigkFqcAwef45/iUZ4iVEcHbgA8oYYVrw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-glZLNFOtJCPTyF0Eh7U7Sn+cbwvKJMZVmGWTHKaUcjdIYWE78E2GJ4G4n3EewhG/ReOtSesgQqfOn6rrgBldvw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-pVJPfHRe/QYZBI2L7KOjdVaYMVrJITc55/cxxN500Rv9ODM+s4nAm7XITDPmU8Cv/nseJUPG4uIGd/ugD6fN+Q==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-2NQXwyay1NP0sXzaaK+UJZZg7VVLAWuWXyp1hzl1WirnbKnUKsAkdxDPJ3JuJvqVs1qlBJY0yVpSvUvr/B7H1w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-c5efK4VIdy5FjfTunql0x3fYzS2iXtVlfKVh2nKbadzJS86LPKs3P7CIv73EJZNR3a7RmYBJ5kUxGmx70zg00w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-wtUMMCC+J+ztAqRTjsz35BoogZ2HLVsnJNMlEl/iPCpTo6CeEV+g0kHipGX1JE88y7hx9EsvEymqoQHarHESlw==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-C9Bipbj9a87/5Td+9GpEe/157VzSDtdQ1JdFhkNqmUipnt5lnK9O+UZ2UcAEFDdddb7qKAYkw9TGSs2oBDSbOA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-4YFeWbR8+q3t+CwVd5JNWwElyxTtpGt4ZBQBURm0jb7oyp6kTrNPBAa5Z8L6SqbSF911KPPyUZI1KZokgdszbA==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-u5nL7y8OqScUX+owhXvpFZOwPerakdd+QRiMutOEx22iIUxZ+PFsrTll3OXK3A6tqujQitO+J0dxrxld1muZhg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-9JX+dN1fTOZ23/xixAFq118j1vJdEKOgdkDUbQkD4wa2mVsD6DlzkwNJtbXuTOUS8GS/JzFizjtk6ZyQgd+s+w==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-tTv6dH8igXDMVf1buSfrr8ws5IMGffSfDf6e9l9xR3VY+a51/MZBYFbYEevNq6+3yyI2emUMP8VzfffHzIAbLg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-0vDJk7pmOVh7iDxUqThgOzPWgtm0v4YIMJ+WH83YzO+8a90UQzIMjgNZ4//XcxpSCLw3jjeVYUkeV015RpsZKQ==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-sGq/FIKKrNBrEVPJakDgCAj23WFduqj2jixK2TbjSbv4CyhWZLlPw1m3f0tsM6xL+KshtJ7bO6bWcDPhkxM+NQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-eekHcrEWDUQavHB6rJGt08F7F7Pxe88tdAemk8z/Hjxa9Tv5D4xX9rNcu0yWqZaz0Mxie/x+DwzxZlmtejqGMg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-icMaYqi+X84N/PfRDAvk3Ksr6xESB5W+O37UwiKjX4MNKNjOpT+INmw1wePlp7pUeA5o9Naqiu48sFv0zPnXCQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "11.0.0-preview.4.26230.115";
-        hash = "sha512-Ac0bFspfSo7zUxqHTDxeWufwcl+1DeYF1VGHQxc8wFqm0/0tEoOqxKbahD30WM0dm44Rd+u7vwavHdPbJLTmXg==";
+        version = "11.0.0-preview.5.26302.115";
+        hash = "sha512-1XJKQNuBjrQO+if0LZ1MRVD1rqRuWJcnWEL4FOCfcgED9pfK8agt+hx2BjfuI0U2oYEVIZUR+og+VhsqlfheDw==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-preview.4";
+  release_11_0 = "11.0.0-preview.5";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-preview.4.26230.115";
+    version = "11.0.0-preview.5.26302.115";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-arm.tar.gz";
-        hash = "sha512-AwbmOVy021z4qo1OqQFpmN59n7goC8wBis75AMDiKvDbfpR12Na2HXHxdBh1RsvwiSV6XySgU27T0fwE1bOGQw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-arm.tar.gz";
+        hash = "sha512-xYkLYTLeLMaJ2zBDwc1/nzL+TgSF0zEmw5xjK9T1RB0DN9eP0LQsdQbnphFI4gz6QCi3nTJyNnaMFHpgKVX37g==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
-        hash = "sha512-Xnv3UDshBlV7bia+agcdU+kXvwQJckJsnJIk0DGSTCRMC8ssqPZ9AZTxsJnmUsKjWEoNk4rBlZi9pVjbpOOwOw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-arm64.tar.gz";
+        hash = "sha512-KytVBb87U7MoAXDwzMBaXrcywnhXw1C2r1dxWr9UQu53sGvzGdbQTlki8VCovlJTr1r073koMDuGWit6MQwzTQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
-        hash = "sha512-9lntUC6iwjKd65xK5eM3k/e3O/1ZqkdGH4taGAhI3nWX4LFXpKqNBiebMWPVksY1lC56CYgMiyjKN26CPaFwnQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-x64.tar.gz";
+        hash = "sha512-caC4T47bdh6oE1hx5fZHaFdmI0l663Fkky3AaKbpsa+pvLXHY2If2/B9np9rggIzIWDCXSuXtL//PH4zzISNwg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-musl-arm.tar.gz";
-        hash = "sha512-StejwLqKnKPEzUfwyluifNSZTxMUGRhxdL5ONghbFEZEIhdegWEYE+oYkF66OYVBHs6+5pICpXOpvZ5WYs5GCQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-musl-arm.tar.gz";
+        hash = "sha512-ANWpZrcB/qBrIOIyv+0BwWaeJR4Nr/PxUxbAhT8cuzW01MnnoCb92QzOUFZ+/EEzoT2VUFTbxE75a6pOtNkjJg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-musl-arm64.tar.gz";
-        hash = "sha512-Y3omOM6wsS5ioOOcdeQK83LSHRSaC1J1iMmflMesSvhmLzjvb9vC3L7JILnF6oiBoAUh6AQxmdyqKP+LFBBn8A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-musl-arm64.tar.gz";
+        hash = "sha512-SP0OfdJ3SwAh2EXcsyumRf5SfXV6seE3PhT5PGljMkzqZ3q+zDzc40ce+aX+Mtqxw6DYZ0yx6Smtus9KjPxmZA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-musl-x64.tar.gz";
-        hash = "sha512-JXjaQaZuDwiEwHUTl4CgPcaWc4yVNT7suq+bx9/kuKt1iYrAr++3XgPKktJL8aLsq+ie/4UWHIm984qBUd3iVg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-linux-musl-x64.tar.gz";
+        hash = "sha512-GuwC36WrjFrKOnO4g9P0IFBLSP46xQQT/d1SGRjLixGQdPWqk+5P9f485ghn8QKlI7kHLnwZggrNH1xGI4Hm1A==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
-        hash = "sha512-bkBhBnRoQrgJDgVuTui0T22iR4J/PlxaEHz1ztWEUJrTHGP9c0f691Ymwix6fI2D/oAbHX4VDbc12WJnOD6iwg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-osx-arm64.tar.gz";
+        hash = "sha512-3AgtDYs8vbWlQy75/6RU6EOmdU9P2zxCe96PXfr5KojHwjVYMwGKA0m25qcfWcCLdQzOtDqhRiYGXxT2EqVW4g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
-        hash = "sha512-miv7b6QfPXfXnG6DR48Va31ca5cUATA6LrGBu8nVCLCtpRa7aHu4jFDvZbk/XDfYc1AGizl3jY2JZRUvtzxKVw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-osx-x64.tar.gz";
+        hash = "sha512-R5KG27s8O0+D+NHxOwy3s82Ibi18YoZnKtbCwRquAvZlwHSoo8ltAhf4by5TBIxwrk7FZeuy5dx8RpT1HPY0kQ==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-win-arm64.tar.gz";
-        hash = "sha512-XPMSKNGlU8MaGgRrPpEdHwpZP9jq+iPahqJyo6YIuURgFPAaNHcsofJcIx0yUwFiPtNwBU6NnUk620kbQ3fhFQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-win-arm64.tar.gz";
+        hash = "sha512-0UPyy9B1UKRhHMH+iLFJR8eLkHe2+E5d4CxQVwl6eyjMs9k5+YiXFoU/BVuLum28V9SkNQtFuTz2K4uEaS70kQ==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-win-x64.tar.gz";
-        hash = "sha512-qwHFvhJ09E8yTi1j3FBzCrD+t4HqXfQoK4MeffyeWJHomm+nuSLncPPhP6nFruOe5j0eYX/kWGIFTC6J9sQgkA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-win-x64.tar.gz";
+        hash = "sha512-929R51lUUfTxTTWUUDES96ZbNU/Dmlks03wKeMwJyyMcFX13h1jeO+dJXzLAhHSElUPjS3dsRTetnBb6a+OTTQ==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-win-x86.tar.gz";
-        hash = "sha512-Vdz2QyEfuYFBCS1N1vS4ekux+6p7anKhhEH+lGhS6IqAGwu39exqfd78tYyN5nMkI5TihCKN5qHUS5aICQDoaw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.5.26302.115/aspnetcore-runtime-11.0.0-preview.5.26302.115-win-x86.tar.gz";
+        hash = "sha512-RhPjydJnI+Qb+qp1M09cXYI5n5vWj3vkwE+VZp2Cde7pTzYhbQmk598XZTdTsDZT9GAVUf/0VhF+Gn8WTj2C+w==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-preview.4.26230.115";
+    version = "11.0.0-preview.5.26302.115";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-arm.tar.gz";
-        hash = "sha512-CJpVqPWz1HwCkw2rvzIS8GosfmMSIlYNactfnlNkLiGKQnmj4EJvQtYMv1xROqh1CFF71OF6r2pbc+yZ4W1r4g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-arm.tar.gz";
+        hash = "sha512-APeEHdQPkyvWmN+RCGabsXchfGcwrNi6olcPY01CkAWJ4TxZNM+gEzv9hxG2ahYnBWiDh2D4WkR8CIFq6a8b7Q==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
-        hash = "sha512-NUJukm6vqRHEWXepKakXMhjAeeKiPORE1d+/mzZtVcgOwoXmO0nnG3cdG6CVoPBNDMdn7fu1vKi6LHdiF9dPww==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-arm64.tar.gz";
+        hash = "sha512-YFcHwqNOvDnL47hXQs2MOdcAhAHkJ7Iz9zRJcOM8EpC1Xds871HpiTKjnhb+frMBMtDO4tDGvJLujrhfrmo31w==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
-        hash = "sha512-r0Fq6t+HE8bbEsLQSB9BY9IQRhaQB8lvLJHjtJ0FtgLPXmI5FpbnKpWdkWt/R7loZngjFiLiytd+R57aYawyJg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-x64.tar.gz";
+        hash = "sha512-34Rag66ck4knFYNkK4N0eZDJWOv/n4yAj3oZX7eK8M3y5vmNVeG0K1dmQ+OjpULm99mKI0JQbyFraWBCLz+ZUQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-musl-arm.tar.gz";
-        hash = "sha512-LgM9A5TbtG5Al9RgWkWoFprbJAOpoL+1c6b2kullre7+OOs0QoDYirnHhBtjFkECSVoIQK3Kval87yIRe447mQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-musl-arm.tar.gz";
+        hash = "sha512-+z+A/3vPzAtKwxx4CKLwiZRFILq3i7d1IhXcdoc5I7bNSm6Muoj+hhAxJOCxSJRx8m4IlYYGsg2sVX6tG+FgVQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-musl-arm64.tar.gz";
-        hash = "sha512-jpaqfXQwdkl+dJjq1o+oeZ419587i0S4Ay8C859cETTxZFkCa4iLyJmsnb9sSJEzq9AlrRhmyE9uw6LUW4f5CA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-musl-arm64.tar.gz";
+        hash = "sha512-4DJrJ38g6xF94omMyT0wasjOoOuHHpEC79Wx5QFDlL2ilFD7JhJWWiuWn7lOZ0Mc0PgxQO6Q+myqLT3P1qbDTg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-musl-x64.tar.gz";
-        hash = "sha512-RE+lD0i3w4u9ZYkkV17xQMH0xhB2Ck2TR31kTVSAVDlTbjwxcQAuFSwzNB6BCFz7nMQzK/RFNPkDNb8D9NHNXA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-linux-musl-x64.tar.gz";
+        hash = "sha512-tpxriicKcpgiEFNX1rgVx0P+maxDgaUMJPOsCv1uu8VJ37AsR0uYi2ma6XlujbEBP/8CEX1Svcig2Oy3cZH6UA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
-        hash = "sha512-nYNE06waXEZk4RLBloKg3w76cAZLNSolUiwLkqDZJ674S4GYcGnouys+9a7E2Cu2wNEzFl+J4mIuDL2BKRnM4A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-osx-arm64.tar.gz";
+        hash = "sha512-llr/5a1kNM9FtraO26ceGqiWB/+Ji+chATkyK4nEIHFyRhyn9tDWMuxPywpU9tXUVBfo9ztemk2dYPsawpR2OA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
-        hash = "sha512-w84K19aT5Ve+wuDnOUl2YmET0xyIpilbeV3sHKkqvNlxGdhT2luU5FqZh1msPDYWRTQt1cfCQuezemsVz/UUgQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-osx-x64.tar.gz";
+        hash = "sha512-eZpF5julkFJoc+TQ5dZ7gXb+2wTXcT55B4YGj66WdP8PC1oUWmRqo1aHvkII+5UJ+a/CqLsbph+RUucZ4DzO4Q==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-win-arm64.tar.gz";
-        hash = "sha512-nnVLAX7GLlWDxFIPLSYAbRA9tKUO3+JsgVyAZdlVyYB5RWr2BFPK9AzZAczf5dsdnTWHqRiidGLPZ5ZwyjFY3w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-win-arm64.tar.gz";
+        hash = "sha512-thTay5LUKP8jdTsfnvpvtDu4t2vI4aC5Wz8NcvKP+mLVeiNQDRR0SVefVS4BbvA/iUNw39jmxMrE+0Mkvfu2xQ==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-win-x64.tar.gz";
-        hash = "sha512-g3iXAfdbENSLG8Up0XA7hlyCysiPzjbQH7TZRs5RJ23fyXmiG60tDx+9E+VcrwRmUDA8oUbNB2ViKRwL/aovXQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-win-x64.tar.gz";
+        hash = "sha512-eSQS1AASCxOtsjDwRHER8bMxdjra+d7wme1Bi6gcc23lTbID2ha/YRrmAitCM1MGY/cjUjpmGHCHdd+KmR08nw==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-win-x86.tar.gz";
-        hash = "sha512-8bneJ1qPZNm4Stf/3d0dtzyddN2JrwZm1UjEiOzJZc5P6Ir2CwpaqmlDxxnay1Tb3vUAPWkKLkFwZRcKpx7q1w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.5.26302.115/dotnet-runtime-11.0.0-preview.5.26302.115-win-x86.tar.gz";
+        hash = "sha512-5OUAhvISV1bBoMVUrcOayk6kx5KpsdV7/zhkFU33unIjS1PwHcpjHRhnbOn3c3Zk5xd/m26R+RLAgTSacoanzg==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-preview.4.26230.115";
+    version = "11.0.100-preview.5.26302.115";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-arm.tar.gz";
-        hash = "sha512-AF6shOPhaq7rQ3fjuIKrnOOvB2c1ylqucjDE9hwYU2VDjQXk8FlFyNXDHO7TVuGEtV6P6wRrAdytZR6F/gkTyA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-arm.tar.gz";
+        hash = "sha512-DMBxgr/NWconeCKJy/VvnC7fAaDZpcV6J1A0J4QCkOwrNVShoXfjFOxo7xup4DPTtnSREJrdvHmEYMw9qYrm/A==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-arm64.tar.gz";
-        hash = "sha512-8EiL/RfMnbtTz0OQUF/95Y79KGr42VmfU7bGUpkMcm3Pe7oEmZgqqeLZ/iII9DFm0UXsgKwmOXBHrhePKNDi8w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-arm64.tar.gz";
+        hash = "sha512-f8cw3FmSZRfsxKp2hm58YvUPxzMfCxJ8nXeJOnFpHb5XYmXfX4Qgikz3jmxtF3XNCS2+BcnpxQrwF7s9yUct0A==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-x64.tar.gz";
-        hash = "sha512-9MdFGLyci5Kxj7rimceRaxbY/60PPhdo+3b4w7e0rTh1u4cYriMRCDMk+o1Y1q3PzD5K7Rd/JpQyty57Op3Yrg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-x64.tar.gz";
+        hash = "sha512-nIk0A5iFjm41vbE3eg9cTYgUGp2tNzA2g8d/b9BJi2pLQ1o0h1r6oCEpg2IuyTeyO4sX41OEAfvb8jTSL4npFw==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-musl-arm.tar.gz";
-        hash = "sha512-4zJLycLGfvLhCFDJ91LxLTKrJUi6tqSRRX+WXRigTQ0gskj4rGUzBy8m8qmH5vrQp8y+NwM3QbE9scTnE/bTXQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-musl-arm.tar.gz";
+        hash = "sha512-qcEJiu1lkfCsVcNLQg7ncGuxxUSkhrZ4xb4OzMS6M5z3nWkwBvO7JrVigs4qk68paf7UdC5uT7P1dNDqT00XRw==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-musl-arm64.tar.gz";
-        hash = "sha512-6bsTBQBxbOpEpfvTASsYf/hNkClHrd0Y9FP+zYOdhGh5zvq4lFvL6PDTPwcJL7GmVmBoUqdl5iDF2KHd2ssjOg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-musl-arm64.tar.gz";
+        hash = "sha512-BKsPhx2ymMhiPWzqx3ycrSY7ArxwtYcmJd26+LXevR+lxknfuBjEfrbX2r6fKKyf0QNNHHdJxDwelDCHwC6JVw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-musl-x64.tar.gz";
-        hash = "sha512-jeruEzw8hobVyT9yGbiPJT05X3ZxfFa4cwEXU94/QE18jSmID7RVERUb335rfxJzJE+/G6EyaS/qwDg9rymLTA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-linux-musl-x64.tar.gz";
+        hash = "sha512-+Tc0LM8vmYaKsEUTgG/tvmnL77hhbhm+NwFk4uFke2I7MjG5pimbtFdR688T3gQQJr86dxK+pqMbZKQtt5RxyQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-arm64.tar.gz";
-        hash = "sha512-ZWgtu/rg941V6lJZhJOeDoAv1sDXINM6G1HQ30gIi94fuHCbU7VCFeZ87yYVmBQNjWD2pwZM8NfopaY5QWp+MA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-osx-arm64.tar.gz";
+        hash = "sha512-eftGDRYp9Rb0y19Yu/TV4u1pkLfeXz8Ru8dfKHEkWzmyxLlthjRkbDADX+vailEF4QCHgHi6L3R1/+sLCCOvGw==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-x64.tar.gz";
-        hash = "sha512-jDZnR7tmeLCGE7ACYI1fK+5dE+yRdziy855ClUfeoXsHP+iQVNYzos8l1y01r0uv6Tqiel9xBuZ1RsgXfViBew==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-osx-x64.tar.gz";
+        hash = "sha512-/4QQgBRJ0nRhFzNV4W9BcGhLbJcGgjRfVwB8/qQ9Ze/VodliuYgW3hmqExn+DKLOdvMLKczi5N367bsxaQSbSg==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-win-arm64.tar.gz";
-        hash = "sha512-/zVuRoMtC44Aw+bTm1QKtoNptLjJgiIX0TRiUMvWPwN4ekjMWrnBKBDGnPLtRhU9kaJG2ExqIi9kRfczlaHX+A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-win-arm64.tar.gz";
+        hash = "sha512-gkAhLWUnQEQ5KSz9XPviVPB82ekAn8ZA9E43d/LlDxc2njOZ9nm2hGOx/4X0REhGT8301RkfGTY1y4W6OgGz+g==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-win-x64.tar.gz";
-        hash = "sha512-M6qjPSbC/Run5JKiWOAi6S5pP4QyZ0PSgs2en/ERpKO/5p7xxuzSnVPxgrmT1YwSArwTcPKDy1dMXf/DAY7Cvg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-win-x64.tar.gz";
+        hash = "sha512-7TG78UwES7xwiZmNxnBhBOvwxqKQ9UOhwjk5Loz4uXowGHtQMP6jKITNHc0C34F1JiBr3cmZZTRGCoSijoRGbg==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-win-x86.tar.gz";
-        hash = "sha512-EkuqB2Rk2XXJ2u2YSzbsjJ/BDuRGwAVTs0WRQIdOWl8rbKeICvtqxnfvR7/un7Ya/VoS8vAKa57SnXEozTv1eA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.5.26302.115/dotnet-sdk-11.0.100-preview.5.26302.115-win-x86.tar.gz";
+        hash = "sha512-gXhe7UQ3A1pBxskCaBZ7vbbrmQttkVlhdl+uEzdqh2rNg0a9sRvJSWf66sMEmOxtGtKTwb3f8+bwlDyVFZXBCA==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 67cf0a765e28..54657ea733d9 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -2,7 +2,7 @@
   llvmPackages_20,
   lib,
   fetchurl,
-  fetchpatch,
+  fetchpatch2,
   dotnetCorePackages,
   jq,
   curl,
@@ -153,7 +153,15 @@ stdenv.mkDerivation {
     ++ lib.optional (
       lib.versionAtLeast version "10" && lib.versionOlder version "11"
     ) ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.patch
-    ++ lib.optional (lib.versionAtLeast version "11") ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.2.patch
+    ++ lib.optionals (lib.versionAtLeast version "11") [
+      ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.2.patch
+      (fetchpatch2 {
+        url = "https://github.com/dotnet/roslyn/commit/0efb81ea44ddf262eb50d71c9d0f1728e2ad7ac6.patch";
+        hash = "sha256-ZZZGMtO1cuvywhPpmwF8PFAGnuidD3yht2TVGCMjVZ0=";
+        stripLen = 1;
+        extraPrefix = "src/roslyn/";
+      })
+    ]
     ++ lib.optional (lib.versionAtLeast version "11" && isDarwin) ./fix-cmake-darwin.patch;
 
   postPatch = ''
