From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] dotnetCorePackages.sdk_11_0: 11.0.100-preview.3.26207.106 -> 11.0.100-preview.4.26230.115
Date: Wed, 20 May 2026 17:48:34 +0000
Message-ID: <522311.patch.4c52b6ce2d70@nixpkgs.nixlore.dev>
In-Reply-To: <522311@nixpkgs.nixlore.dev>
References: <522311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522311/commits/4c52b6ce2d702effa0ca79ad11cc6ca73c7b13e4
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5b4c38fff983c34f70d31f038a75f51aa75f896)
---
 .../compilers/dotnet/11.0/bootstrap-sdk.nix   | 156 +++---
 .../compilers/dotnet/11.0/deps.json           |  48 +-
 .../compilers/dotnet/11.0/release-info.json   |   6 +-
 .../compilers/dotnet/11.0/release.json        |  14 +-
 .../compilers/dotnet/11.0/releases.nix        | 460 +++++++++---------
 .../compilers/dotnet/source/default.nix       |   4 +-
 .../compilers/dotnet/source/stage0.nix        |   6 +-
 .../compilers/dotnet/source/stage1.nix        |   2 +-
 .../compilers/dotnet/source/vmr.nix           |  11 +-
 pkgs/development/compilers/dotnet/wrapper.nix | 420 ++++++++--------
 10 files changed, 566 insertions(+), 561 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
index 1d9b95bc7c0f..e7bba6ecd868 100644
--- a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
@@ -11,8 +11,8 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-preview.3.26207.106";
-      hash = "sha512-R0oOS+lwsTaHWnnvA4dBR3tW0DYczn+UZJzZ8VIrnv0NAvfsVtWmFZTW1RGm+5EMl9WcESvbwTdxtN457OfINA==";
+      version = "11.0.0-preview.4.26230.115";
+      hash = "sha512-meGNYQOi8jBpQMo6v49GEUXlmItNKS7Gs/O1NgNkvHXgC7GEARL4R2fQANRB68aDUmv/YJYIsoNe0vEJtpm71Q==";
     })
   ];
 
@@ -20,89 +20,89 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-vXKuBO0i9nUi9uZbtEl3henxyik4SsWJwjTV5Qwz3W0OcE60wc7vAGiS5mpp/ri8imRoOOwqHv7LOWMwVquCLA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-XGjNNdP0RYZnULe5XUwjy+xAcy6xJTRbYac+BGVtQgHcSQqMa3aEmjHhdrm5zmrk5viDmNkeVXgFdGbFyrLj4w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-a64GvXhuEc4ivI6jI0tgAllXmkhxMUdTZgkfH5VmMpuQqltqYFj/c3HeJp9yeCX0fqO8dRVzeFshWHnEoJk3KA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-dVF+cNdSNW3MUwbaOG1wItkku3TC1NdZ8UAVWXFLpdYjnXsJxa8jKYRWXNKkrhX1vSXTg9WXfVa37chiXnV2zg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-vBJCIWQCfLS2IBJO7fy2OaADC7nG1GF6lUeJVpZQkjFJaT7NsvNBVV9o7h6lSoP5I0jK7Wi/CY0gJ3fF84wEsw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-WWV0uLwFZ7VKvyPExKN/1zyNn2sZcCW2SDLRrBjm4SOzFKTun0Ry5/h3lsKhJV3W4MIfg0jzz4MkvJCoWUw6SQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-G6RhMVU6MAMvYAy9Eoq5d+bOQ4aNFslQTit7h3ejwyBumR8jJ4La+ck2CVunYhzWq5W0nzYzRKDr9VXIRKZW7w==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-vZJuvUHupp9sQn/elRNlJV48eOnn/ipI/i9Es0iX8/K5G0gwFZM8x23RKCGguD3SixQa920iG9PIILO5vi83uA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-6Qh5ssxzcqrDlgI8EDs50xdkMSk8QRNCvGzF4pf2PJKrDRwf/JWJZuVhzD9VnUQYj4FT7k2K5E++zTWfmeqjXg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-GPz+T9ekHDU6Cz77cZAb3j6oTWX6x7MWpQcZODG3oyYIUQDxnZDA4TyHa4oPP1M752AD/04YjDgIbc251UvfFA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-v7xwwXjh9DeLO61O4Zg3kbuz3WOhlWssK0bgJ+nqe87IYNw4ky4aQy7OtO9WlASyMA1FB5kr3FUg5nNrkZVpjQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-ClgjzA3FARuAGy2QzH2W+6piH1ZzTvcNu381tMJ3uG8jtXtDi0xUOUDQspe23cQfLCqN+Qsq/c6y7KKjSIOUTQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-S8gEsYiwDhFSFVI+pWt8x7fNYYAuYbnb1jevZRUYYh2oKyJtmDqMJmC6wOoppzEFO7qnkYOOrhpEabbeKJsmZQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-RWBchG2utMkAYKoensBbDoLWjeOBt3V6d62UAv9SQMlw8AA/SxhITMnYivfhz7+amsl1Fkyno50qMF3Cgdhx8w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-tqmapfWDTNsoVsZD/qFjt9YTnurI2Yk+MRN1O9Imzm50H2xLbcZ+REeozRaetoTJkNjjOqnlnQsBgeFuRLQzpQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-hB544iGw687/lyH7Eef5yG+s6AOkKYct2/tkYKiigyKYCyf+c3PpNEPVDqdSvrUl9dMFZcNF82f1Cd0K5iL0Pg==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-6Wx7R8lAJH9+STlTmhvkeyOPTHwtL88boOFzXBWykV0v0yypzdFvdOfjAvf86zSW5mSQMY147yATjckSE3q2gg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-dG9xTx/svwU/510X5muBgOpnRiE9MseuVW5b6pOOKbFVMFkbBPyFJiE6OA/G5D8wFmLmhWJx7fbwIhx62S03oA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-mL6CWnO7yosgKNrzCOinLs7ty0UUipr1uRqRjk6qjm8X4tpGAedjjUtarEmXWT6Z9WA1DUNt8GpXnqIthJchRA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-6wKUT6orpI8OxuATEeY/w7MUlJjpOD5auqDiQBOnw3Nt7Gp8PogS8w+7KkbuGPPvGXDpv57uKKYb8QvhVS1Mew==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-FfDI3F7L8vT15tzaubmNYc94APhUfDQFfOaKsBuvcgBiyVaM9qdN7shTH1zbW85pTE3m1G0zvVpGC80Z7y7PYg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-KdMP3kQ1v4QY88/NUoViZ3FRhFlZ70J/a47CWQNlcO+JbtJbGaDeQHDaN1UuYzlRoiRMNnrAkP4AeiczXawZ4Q==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-45PH1vwghcp6ffZ6sV7PPsJw6AHWqC4wEwydh2cxwiikY+OmWAFeSpAAPAjY22zJ7Xo0F1s4+AO66y4CtrUaOw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-pFT+Pl8REeUeb6k/R6M88ymFnOgT7wyXOm/Xv8NbhEbf+6a3zKujJ4unxHTMaxxOuGg951AuIDL7EJjZSnqmXg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-k39ojqAMM5zpLrrM70KhDN5dVMkPuaaNDEQqxD/5BIzx8sXH5q3m9wyxhPAjEqE6gNESSuMNUroxLz7U5e+4AQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-QXceP/hL/OmI996pgqkzK7ewK9F1JpoE50j/TXCMdFeZ9+UIclXPXmReGVVeiaF0vQn98ojHQ/T3Ek52VSXTpw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-OTDRYrIgu1WN6Yy+Jb43gSdNMhUF4dXSkOi8pqUfJFn8MH6lHtJfGYSa0KrE61jWwKKUWdXLAx42Gpne2oonOQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-TNvd7Vtnk2Sa8nGBm43Jpo2OUBI5AUAgxLErUhr0Jx0AjfygLyZXcA+DmQvaV/W21uK5i7gOfPpKjF1ly6VKTw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-flnO+/DUeZE9SUmkyIlMsZrvVomX8eshmKUxzYgO+E31TazXiXwvA1J7unq86gQVXlrmoV7xutlFVET56UmMBg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-oFkAx21lC4syl2Om26OXM+M+FSqUtVoN5xct6dV+3Y4XfB4i1wfPlvlgXP4qE2jXnIFKntr6F6xCmmT1N9itVQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-RVOrXi8vm+AB/6Ma3kO3cOTpMxg/B6td8edIeiu96XyrOB43HhoNc4KLJYt3//2Zj92sBip3QZhOB66+XvWMbw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-r6mLNLoAxWjp4N2/wnTY8ACedn8AdYX8gY+KcadYqp23lHChy9Av8RD5+dExiMKOrrshr8RcjdnljkqLXq6URw==";
       })
     ];
   };
@@ -111,119 +111,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-cqn+9UZlNhkzywCde0Qnn64+DvrneOw63CGt2l49gIlPpROoy3XZ4NxpsSAq2coyeFYzYCc4Yt5zym0Sw4MTfA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-ojhvqeG+B2wdOPhDonifLvcPUs1Qqs4RvAkWHB8W+FSEHbEeujpsZPM4stdWhyYfSYgwS4Tdhag31yCKsaGOQg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-FMwUBAikT2x1waTYFb5BmDqM6l+5u3DUkcLcGUeQRXUlp49llUjDPJ7lNgi2RbWoDKlNGk1uaMs4+TfDzCsdJA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-gjHdQG7gLRo3dm0CmTGoLsYRuKY3g8Yo1xhGVrvrm3eFaEuBL9mHxt0/qHKY6Qe9glPqa8yI6i495ohmD9+Y4w==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-uy0CwGFb9UBJyud3t9DTNTohncZKKxaL0adsA+/sQ1lRt88qv6fZlOfWj3zH+s9H8RlreDQNmnWVp0R7Ooqb1w==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-h73OQVRs+Ay9kWrhAYpTRn4yMyC8nfA70aZ8/PwFXp9O1/DWZJ1MlTCBmVjx+Sj2LAxxgsd/G/TeyAoXPkIubQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-1aPEbl8CyJK+JaSKp5aKGXTptfU+4MqLN1cKeXehibb+ujjrOnsaaDbS2z24l8ygCSSbgiWNtc0AtWoKzGl5Tw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-rONsf1CL1LudPVWGETZGgpj24qCwk2EAWnqWz/7j0O8See6scf8qIq6UW7l8GbDite7Tk/lxdviasIc0uGgf/A==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-hBWzZdGL4XCxxsJ+mL9il/UZeCe1F/p8ifC46u4GpW/r+13LWdxm9DA6Gd9A/gX5IfltOE1CxWZoG8EXP1J5ug==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-rTyL3lw2ZL1vpbsSzptP4qLDiIJtolSB3oszZKkAcVSxTvP0Bq9a0tgod+TUkmX23TiB3mL1VyqyXVF8NR1KRg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-3UNG8Dpxb3efcwjFkkA4Nll4tYuEsuSG0EV59yVBMWmWDQlqaYvtDHENNCsqpUWtCcRP7ovre5jVQMi0mC9+JQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-sT0KbIvmMRU0RaAKq44xzTIbva+egNuCzau5YfYY3Pliu1amV1RHnzO91zKQuAMTmSw2IwQyhZBCOmF8R9ABBA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-yGn04OHjVBBHhbutZdPGYjWIKHV7ezRBKheeeXB0739reyAGH2H0RbGvTN8jgjiUznUku/3os7h5xvq0sxb5Xw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-dQjz4BoZVg0FgRIJlASPN+xFYNFEQgMOyZBCfy3WnQQ25sWvO3EY/0ghcrz63NGOOf4pZzhv+ORmfNHOZf9/CQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-6X+HPPT/dFsr5a98MsB98F2jrN4aGOAHCbGWyvaY7uyGJpoODgozPd0BiRHZqi6fHRn/ykEijsoBss9VDqYIfA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-+R4FLjcOxf6eLSu63UZE3HmUjIW7CH06cvmKzGcQJqq5OGCNK8JvUsFE8/3e+Hkc2kh0xE9tseS+OMJgYtoYOw==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-preview.3";
+  release_11_0 = "11.0.0-preview.4";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-preview.3.26207.106";
+    version = "11.0.0-preview.4.26230.115";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-arm64.tar.gz";
-        hash = "sha512-7wbJJQgr5bxq0P7AqzPP5HlfltWuJT35MOfM/6AXZD7cYlwn/C0mGeaU+bv2eOQxq51hQ2KqYW6PwYyORNbDHA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
+        hash = "sha512-Xnv3UDshBlV7bia+agcdU+kXvwQJckJsnJIk0DGSTCRMC8ssqPZ9AZTxsJnmUsKjWEoNk4rBlZi9pVjbpOOwOw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-x64.tar.gz";
-        hash = "sha512-YWlN4Oj3rExdqgOmo+2/mSQana5j2cAhU9kd+d9Fs/2y1UEgMNblL1LCdYLWNq2Ra1T/iadXjecka3c7/XZMBg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
+        hash = "sha512-9lntUC6iwjKd65xK5eM3k/e3O/1ZqkdGH4taGAhI3nWX4LFXpKqNBiebMWPVksY1lC56CYgMiyjKN26CPaFwnQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-osx-arm64.tar.gz";
-        hash = "sha512-chpOHW7SSvTiMoiXzFYgbXrri1hL8irvHQrhE44vKpYk1U40uIam2QHTnvylhtbptzA02EZmfjQ7NURXUeDgJA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
+        hash = "sha512-bkBhBnRoQrgJDgVuTui0T22iR4J/PlxaEHz1ztWEUJrTHGP9c0f691Ymwix6fI2D/oAbHX4VDbc12WJnOD6iwg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-osx-x64.tar.gz";
-        hash = "sha512-q1Sr28wzzVdPMh56SKh6EiHz4v6ShpTtAFPhZHXqCqywiRyDkpKt8DrK+bTzJyl/+fupvF5ufIX1lXjF5rch+A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
+        hash = "sha512-miv7b6QfPXfXnG6DR48Va31ca5cUATA6LrGBu8nVCLCtpRa7aHu4jFDvZbk/XDfYc1AGizl3jY2JZRUvtzxKVw==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-preview.3.26207.106";
+    version = "11.0.0-preview.4.26230.115";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-arm64.tar.gz";
-        hash = "sha512-QTXXbJGgJGjO3FnJrHV7C+2x9Yk5F2Aq/d4qJiIaG4KP2q7+92SomqUyAR3Pv3hEc7d0DJK5lF+RJiV8MoSWnQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
+        hash = "sha512-NUJukm6vqRHEWXepKakXMhjAeeKiPORE1d+/mzZtVcgOwoXmO0nnG3cdG6CVoPBNDMdn7fu1vKi6LHdiF9dPww==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-x64.tar.gz";
-        hash = "sha512-Qk3G2hG1tq0phI/qocAV2jRIqAr0q5U4MqjwUifK+LFtbvxPADtnXkfrI3ugXxVEBlUGye433ZnnAfXf1eCfOg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
+        hash = "sha512-r0Fq6t+HE8bbEsLQSB9BY9IQRhaQB8lvLJHjtJ0FtgLPXmI5FpbnKpWdkWt/R7loZngjFiLiytd+R57aYawyJg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-osx-arm64.tar.gz";
-        hash = "sha512-h8DGOlCEbb1uuzXtXlcD0fag7xGEXbe9lAFORo9UcmaAbDQMSE0bagy0VwCdlaK47gR/fbEdqQ8Nz4TygTy+0A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
+        hash = "sha512-nYNE06waXEZk4RLBloKg3w76cAZLNSolUiwLkqDZJ674S4GYcGnouys+9a7E2Cu2wNEzFl+J4mIuDL2BKRnM4A==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-osx-x64.tar.gz";
-        hash = "sha512-vrGy7EPCRHRPD42q0Z1iLtqGrKVbE1LyUVOjf11olNBVDeqsUIFS0PP0qbKXypZX9eIJ5hZ5xZ5A+gZAMqkL7g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
+        hash = "sha512-w84K19aT5Ve+wuDnOUl2YmET0xyIpilbeV3sHKkqvNlxGdhT2luU5FqZh1msPDYWRTQt1cfCQuezemsVz/UUgQ==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-preview.3.26207.106";
+    version = "11.0.100-preview.4.26230.115";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-arm64.tar.gz";
-        hash = "sha512-lgL0cIMGlW2QJ39uydsJWDprRnpZWIuo+pWZQODCVZek5YUMP7xcUzvJxh/DxTMJsl5GSNii+ynFDrDfRlO4iA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-arm64.tar.gz";
+        hash = "sha512-8EiL/RfMnbtTz0OQUF/95Y79KGr42VmfU7bGUpkMcm3Pe7oEmZgqqeLZ/iII9DFm0UXsgKwmOXBHrhePKNDi8w==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-x64.tar.gz";
-        hash = "sha512-A6nmiA7NBzAaKuleTr6gDfdYqAhDaDyjo1xGFd8ySTE5/KjDuCCiKF6xVY7HGS39AIFlYIndDSJhOL3GuY5SGg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-x64.tar.gz";
+        hash = "sha512-9MdFGLyci5Kxj7rimceRaxbY/60PPhdo+3b4w7e0rTh1u4cYriMRCDMk+o1Y1q3PzD5K7Rd/JpQyty57Op3Yrg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-osx-arm64.tar.gz";
-        hash = "sha512-whvgDXbhNV4fiNXn94aBPpe1Yf2MwQQ1b86ic8hVOJ1Ccsjz4n3g8Ne3WVafLHg9QtGUWQ/6lZxGo//4MXRhlw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-arm64.tar.gz";
+        hash = "sha512-ZWgtu/rg941V6lJZhJOeDoAv1sDXINM6G1HQ30gIi94fuHCbU7VCFeZ87yYVmBQNjWD2pwZM8NfopaY5QWp+MA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-osx-x64.tar.gz";
-        hash = "sha512-A21Dhd/gYrwrI4URqEKslaFGJvZEAh6nkTEjs8dwgaOIzBWMtU3pYC1VAkSeQVm/TBGoYQalwSlEZWSW3jV6jg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-x64.tar.gz";
+        hash = "sha512-jDZnR7tmeLCGE7ACYI1fK+5dE+yRdziy855ClUfeoXsHP+iQVNYzos8l1y01r0uv6Tqiel9xBuZ1RsgXfViBew==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/11.0/deps.json b/pkgs/development/compilers/dotnet/11.0/deps.json
index 6d0a433d9715..a048ce608ef0 100644
--- a/pkgs/development/compilers/dotnet/11.0/deps.json
+++ b/pkgs/development/compilers/dotnet/11.0/deps.json
@@ -1,50 +1,50 @@
 [
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "8641480a8b017d16911d94a991dfd027607374c23d274440686340636e34f6ca",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/11.0.0-preview.3.26170.106/runtime.linux-arm64.microsoft.netcore.ilasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "sha256": "4530f00e587c4c3b8b3eec16d3ba219e87f971991a9ac7ecce5976d7b0a2ef82",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.linux-arm64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "0ecd217eaf1afa922dc7c9256e5a963a916cd6575c816c2ae810f323f32c7408",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/11.0.0-preview.3.26170.106/runtime.linux-arm64.microsoft.netcore.ildasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "sha256": "743e8399b07c29ba7f8aae340ffa5f006b5d7cb0f569caaefc786dd4c11528c3",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.linux-arm64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   },
   {
-    "hash": "sha256-TXQxQrZGNq6UGo7IvDBPFQWV04sPmEESDUwM21xaLzo=",
+    "hash": "sha256-iOP9XU4XSaQTgQq5AD4+gaewej/U/8/OVa3Y6Htb0aA=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/11.0.0-preview.3.26170.106/runtime.linux-x64.microsoft.netcore.ilasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.linux-x64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   },
   {
-    "hash": "sha256-ZygmxjHoenLS26I2rGrmJQCeAMmsWooeQIcoi3HASPo=",
+    "hash": "sha256-y/r2HSAmJDYunkj8wNOqcL98spCZT8nnawQPy7aNGhk=",
     "pname": "runtime.linux-x64.Microsoft.NETCore.ILDAsm",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/11.0.0-preview.3.26170.106/runtime.linux-x64.microsoft.netcore.ildasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.linux-x64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILAsm",
-    "sha256": "19d29f729500ae89efd5631dea500a0fd38e71e6d8beefe9c94514094d1c704d",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/11.0.0-preview.3.26170.106/runtime.osx-arm64.microsoft.netcore.ilasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "sha256": "7129d5f82fbac3afae597037d528008adb5b4bf5a8e3afe439a9b9bf53faedd9",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.osx-arm64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   },
   {
     "pname": "runtime.osx-arm64.Microsoft.NETCore.ILDAsm",
-    "sha256": "070e2f352ee9092e326bcde55cfccc35264632df45790d7b3bb9644332aabc7e",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/11.0.0-preview.3.26170.106/runtime.osx-arm64.microsoft.netcore.ildasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "sha256": "15b152fca2277530ce7d4d9d5e87527baf6963a278c6404d4ecf2227b416cc4b",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.osx-arm64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   },
   {
     "pname": "runtime.osx-x64.Microsoft.NETCore.ILAsm",
-    "sha256": "0fa450687de10e874466a3d7e20accfbca09fb563d772e0574fc635b0c754b8e",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/11.0.0-preview.3.26170.106/runtime.osx-x64.microsoft.netcore.ilasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "sha256": "319db4a348cfa15e00637302a4046f61f18aaeb3a475bf6bd1729a8b3761cbeb",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/11.0.0-preview.4.26210.111/runtime.osx-x64.microsoft.netcore.ilasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   },
   {
     "pname": "runtime.osx-x64.Microsoft.NETCore.ILDAsm",
-    "sha256": "d2a9e473be0478f81eb7adb050bf40905961775f0634393d3d639bad61bc966c",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/11.0.0-preview.3.26170.106/runtime.osx-x64.microsoft.netcore.ildasm.11.0.0-preview.3.26170.106.nupkg",
-    "version": "11.0.0-preview.3.26170.106"
+    "sha256": "b9fae7b4a46ffb37f941a2ac64ca1c6ec5fcaa2bb9049c0d3f0defe9cadef777",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/2303eb2b-8177-4b47-977a-e7278e3abf72/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/11.0.0-preview.4.26210.111/runtime.osx-x64.microsoft.netcore.ildasm.11.0.0-preview.4.26210.111.nupkg",
+    "version": "11.0.0-preview.4.26210.111"
   }
 ]
diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
index 877a62e38fa7..cab015291ae6 100644
--- a/pkgs/development/compilers/dotnet/11.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/11.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-bEBjeTouvmbflQ7U1DuUF6nV8SwTeuCNXnkkCqOObDA=",
-  "artifactsUrl": "https://ci.dot.net/public/source-build/Private.SourceBuilt.Artifacts.11.0.100-preview.3.26170.106.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-UwpEsw470lF2nV6eea4hcK6KmP0MJinYH2Zrdc9HbVA="
+  "tarballHash": "sha256-I8HwZN/nXizlwlfK5foKAy1pfz2LdnW7n3RUDSe8CT0=",
+  "artifactsUrl": "https://ci.dot.net/public/source-build/Private.SourceBuilt.Artifacts.11.0.100-preview.4.26210.111.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-OGY/fR5XPv9mPCAN1N7a8ahGLwLV2RWfWgKbEzgzNfA="
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
index 3ad38ebe0809..c94dd3dae5f9 100644
--- a/pkgs/development/compilers/dotnet/11.0/release.json
+++ b/pkgs/development/compilers/dotnet/11.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "11.0.0-preview.3",
+  "release": "11.0.0-preview.4",
   "channel": "11.0",
-  "tag": "v11.0.100-preview.3.26207.106",
-  "sdkVersion": "11.0.100-preview.3.26207.106",
-  "runtimeVersion": "11.0.0-preview.3.26207.106",
-  "aspNetCoreVersion": "11.0.0-preview.3.26207.106",
+  "tag": "v11.0.100-preview.4.26230.115",
+  "sdkVersion": "11.0.100-preview.4.26230.115",
+  "runtimeVersion": "11.0.0-preview.4.26230.115",
+  "aspNetCoreVersion": "11.0.0-preview.4.26230.115",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "a8b33e7593686eaee701cd124daaabff2311634f",
-  "officialBuildId": "20260407.6"
+  "sourceVersion": "4370ea16341331f045fa9b89cc46e03aed27195c",
+  "officialBuildId": "20260430.15"
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
index bcb6366047f2..4f22e021ba72 100644
--- a/pkgs/development/compilers/dotnet/11.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/11.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "11.0.0-preview.3.26207.106";
-      hash = "sha512-v9ejIc1iBCwhl8FAuZY/qCVWJBrgWOr6MfLSsYodTFTx2V/X6LKU1Fe24LegPnbpoXqIJmLsBIQrO4KoIxuvSw==";
+      version = "11.0.0-preview.4.26230.115";
+      hash = "sha512-sOvB52dgtuR3sLYyb3Cg+B4FpmP1vCMrB0cxHjzkzPF8GsHlM0hBKPUIMTx5xAWLzPTIPU4xZJPaC9cxjBJw/Q==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "11.0.0-preview.3.26207.106";
-      hash = "sha512-ecGx9UpGsZkAlNFoZjtDXwuAuh6wCPNz55MLUhmLINpAKyrtIxX5mq6BQETx/P97IeJaEWSWX45OF4+d/YMj2A==";
+      version = "11.0.0-preview.4.26230.115";
+      hash = "sha512-67Ggrr60W8GnuJxQ4MYUF5nDObgervVRN1+A7sqecLiT33U2HdttI8yIgiGJz+odecPfNkqs8ZTPWCibG7UDHg==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "11.0.0-preview.3.26207.106";
-      hash = "sha512-vm5WP67IC1Np4BKm9Ru+LbzSRhA1bkYy8zrZgvp/UwH3j6ZYrKNqjRt0wO36gNe6h4wWhonU5815ML3pWApN5Q==";
+      version = "11.0.0-preview.4.26230.115";
+      hash = "sha512-YFqrYZgZPiCPFX8ShZgkUCaZRZRFpYQ1s2nW5viVgP4oC79/L375dGneVzZjyocUXaG/7njL76xQSGfTXvbwIw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "11.0.0-preview.3.26207.106";
-      hash = "sha512-unbntVG3e4LZW6HNkL85AapaCPrvCLdKn7AegdVkIHL+DRaN4uL+Rzu6UyloIx771dnUHqve0E/no8mJ3WHc5A==";
+      version = "11.0.0-preview.4.26230.115";
+      hash = "sha512-XM1tVxzTTHMdrcbgFitjppxsnwz8rtxsEfPa/cqwr31GJAqYv2cdjIr601wFqza7C9MJ6j/MG/hMSKDDZPqQ7g==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "11.0.0-preview.3.26207.106";
-      hash = "sha512-H1D3C+gp/xw1yY4K2dSR2r9KPaRYv5QJ2AThbZVcIhkLEYaXMnw288Qzxp+PnLWUyeUXloTiNpKxZKd5XqDohA==";
+      version = "11.0.0-preview.4.26230.115";
+      hash = "sha512-jejVFlJnx0gE8UxlyHQ0qwwyAcbM4IfFIWUvFNUWoBiY7AOsShBGY21PSZE48zPcbH3Bs2ZouDKPqvv8+T3Anw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-preview.3.26207.106";
-      hash = "sha512-R0oOS+lwsTaHWnnvA4dBR3tW0DYczn+UZJzZ8VIrnv0NAvfsVtWmFZTW1RGm+5EMl9WcESvbwTdxtN457OfINA==";
+      version = "11.0.0-preview.4.26230.115";
+      hash = "sha512-meGNYQOi8jBpQMo6v49GEUXlmItNKS7Gs/O1NgNkvHXgC7GEARL4R2fQANRB68aDUmv/YJYIsoNe0vEJtpm71Q==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-qYL5UAYuutTQcgU4mCHmpOrs2kBtNFvcW6TVuLtCbxyiF3bBBF8CEAIdXy60N6pUI3IbCMkXNvXd6g5AeIKwcg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-GnW/iB7yW2FucToowyrsEKsAocgYcrF0WJ9kve/zqGN+Ale6BRssGYB2QcdNnEGJgnDNZjaiZZiDKuu84C9Fxg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-vXKuBO0i9nUi9uZbtEl3henxyik4SsWJwjTV5Qwz3W0OcE60wc7vAGiS5mpp/ri8imRoOOwqHv7LOWMwVquCLA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-XGjNNdP0RYZnULe5XUwjy+xAcy6xJTRbYac+BGVtQgHcSQqMa3aEmjHhdrm5zmrk5viDmNkeVXgFdGbFyrLj4w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-G6RhMVU6MAMvYAy9Eoq5d+bOQ4aNFslQTit7h3ejwyBumR8jJ4La+ck2CVunYhzWq5W0nzYzRKDr9VXIRKZW7w==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-vZJuvUHupp9sQn/elRNlJV48eOnn/ipI/i9Es0iX8/K5G0gwFZM8x23RKCGguD3SixQa920iG9PIILO5vi83uA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-6Qh5ssxzcqrDlgI8EDs50xdkMSk8QRNCvGzF4pf2PJKrDRwf/JWJZuVhzD9VnUQYj4FT7k2K5E++zTWfmeqjXg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-GPz+T9ekHDU6Cz77cZAb3j6oTWX6x7MWpQcZODG3oyYIUQDxnZDA4TyHa4oPP1M752AD/04YjDgIbc251UvfFA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-tqmapfWDTNsoVsZD/qFjt9YTnurI2Yk+MRN1O9Imzm50H2xLbcZ+REeozRaetoTJkNjjOqnlnQsBgeFuRLQzpQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-hB544iGw687/lyH7Eef5yG+s6AOkKYct2/tkYKiigyKYCyf+c3PpNEPVDqdSvrUl9dMFZcNF82f1Cd0K5iL0Pg==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-ufweW8RLeV5oBvsOVIYhhq1fgpf3UHoOj+FYLN/q5MCw1yS7RKQpilpk09Gwqi1yZOPX/0p2DV/RKnIlrtS/Wg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-QAIBcV6Pdw2C5aRfzdEFlqhtSOhYZEWfI7Kc50luQxyoc7AlFXvVR+emuhfG0FZb48IJK4k6AUuZegZn5jVnzg==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-K2IH948OGXOKv3gyUAUQWEES1iyu6Mkbxywl26nU+2QH44A+XAKECcRhXnENQz0K7PX1xmSNaMPfJqZPrqRvPw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-RBN5UyUj/R9+yDfLa9z80yzFkJdaOAczFbHtJfyvbc6qSTiNb7IWnxh0atAdy5EIw1XNpv9X/yNQvPCyjjR9tw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-kzqFLg9HiUZYTztg9s8wrOuaL28zcwR4n544ym3RgQZBN8co5irQmxfGYYycNLe90tnZMd33dzTHzCS4w+7Jyg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-7Qp2BYtuMoqy6KCvpoqzBQKbJqury4bcmhZ5XTD97tsgfq4rlImaqc1FpGP7YwCDiEJ/uTYyP0kPtQ6yRy1UqQ==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-92+59M17m2iYairYoxMSlGntU9SsyUIO3OFP6rlMwa7m/CKL0rQ5iolCz4m4WbBAuVtKARhe9bWUZl3FyzJI8w==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-6xK9SCyRm9XfrITszhNNemAVhED/PqiYLJQ8Dj0MNdWGt0mfOiMCeyQzxYjYymI7QZFXtOs5HUBqIdH8d6Tdtw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-JwTIT49618ShygrCZlFxawfdroMPv5tGrtnml/MFw6570F71Xp9hTtWj4HcGgnSAs0q5FWtaZvvoGxfh0PAniA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-wE2OCXdw9GzYMK3YKEwwfonKATspPbQ3uTvxIqOxZRNa7x8irEJE7mtFU18NmgbIqWDkUGlwTjS9Ery4pJZL6A==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-6Wx7R8lAJH9+STlTmhvkeyOPTHwtL88boOFzXBWykV0v0yypzdFvdOfjAvf86zSW5mSQMY147yATjckSE3q2gg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-dG9xTx/svwU/510X5muBgOpnRiE9MseuVW5b6pOOKbFVMFkbBPyFJiE6OA/G5D8wFmLmhWJx7fbwIhx62S03oA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-45PH1vwghcp6ffZ6sV7PPsJw6AHWqC4wEwydh2cxwiikY+OmWAFeSpAAPAjY22zJ7Xo0F1s4+AO66y4CtrUaOw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-pFT+Pl8REeUeb6k/R6M88ymFnOgT7wyXOm/Xv8NbhEbf+6a3zKujJ4unxHTMaxxOuGg951AuIDL7EJjZSnqmXg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-k39ojqAMM5zpLrrM70KhDN5dVMkPuaaNDEQqxD/5BIzx8sXH5q3m9wyxhPAjEqE6gNESSuMNUroxLz7U5e+4AQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-QXceP/hL/OmI996pgqkzK7ewK9F1JpoE50j/TXCMdFeZ9+UIclXPXmReGVVeiaF0vQn98ojHQ/T3Ek52VSXTpw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-RVOrXi8vm+AB/6Ma3kO3cOTpMxg/B6td8edIeiu96XyrOB43HhoNc4KLJYt3//2Zj92sBip3QZhOB66+XvWMbw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-r6mLNLoAxWjp4N2/wnTY8ACedn8AdYX8gY+KcadYqp23lHChy9Av8RD5+dExiMKOrrshr8RcjdnljkqLXq6URw==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-C7DG8JmkW9Sg4eCCRHRNbvKtjLC/gqG87Rc5/98l/ND1lQUt/zpe3i4W7KkRaF27B9J4Gq/Kp8v42lopE0Kc1A==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-KkHwIjKHdnFALQkRT3Tx7jC682rR7u4btTVExc4aTy1kQnMIgu5spw/OrOMtkJBJagIK8RY33AvI8vQyWa3tIA==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-8NpmV5Mi9uazvpb5dgKMDaP4h51oaXQm2/zJ9AQkOLCaHTuIC0QU5aNRv4Zv12yhJ+1tQVXtcr7PEGoa6ftdiw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-YLf0gAaQe3CTcFXbvGVo3Q/ycg9XLBfJawq4sr4sH9rMOhB+ffqfD7uRpltwUW3Pmnj4ATmrvDiGIk4rwAevDQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-/Jg3oEfmXEY4rRR8EGz5Xu/mU5SZnGzqJe0wPoDCgJbtf3STHRTtBZkB8+DdYss25dkq+yMzCqJDg79beJ3atw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-2/mVvnQZSbDH8gU6RJsLvoaznvJ6bGowIp+e7Z5RTHANbXvimkUjNGDE40XxqzdNOi41yLcbkNXBI3mpTsVF7Q==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-+WSonFTv7KjUG/lpJ8yojhJa0vh7Gi9mpg10WXZeQ/olGKe+IJBf45DpUWKQG3XiehUg5ZbQSKW1Mph13EuLVw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-liFPUkGA9K7bBR8aux92w5OeccS0ugLWQEAyImL/1aMNvDm8omiWrWB5aktSsPao6HBf+lEasH9ZpO6gxH9yNA==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-+Z4QLOIOxxWnel5s9bKr6xzITVVrLOnmCxq19haSZj8gF5VvtuSvoxysD9mj6JWfGLWrYCMWuw/TLtk1ufVmRQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-igBz1OJcF0CQiRWyaOIftIcfCvveuUKtx5erFFTGItdfXVszXxb0/UQRgyXsVVMHLKC+6fJeJ1ClTr6GNzKiqw==";
       })
     ];
   };
@@ -165,452 +165,452 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-9xhdqwdodcbW86pgg1bue/1D+OMkoku+HIaOs+Y2HeEWWUkuvGaVknt1ZPURhNN6LoLGioshBwiLX0FZsBm7tg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-Lmv5+83ANACntwvRW15mTPxiPdVK5TMUFR3iKqWCsMKHr1JdPA5JB01zU1NPzsCzO9rDR3XKFtP5lAHseu/jNg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-QzRRGW+09aDpSSFtPeDVkSvvZHO8wRV2uDvfwGBXFwAvS7T0srl/iF6yqlGGLm/O00YLexvUbvbo21/I/RvSbg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-BJxyXvEZouZveaWlMFoKg3kG8kDQ3evWkV4Mhzgvz9M+JEwviL0qofWvcprIfTbiUNt6OBexOe0LqVL1DoaQSg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-tzRhQBoSzqbQvL82tpdy3AOr+szIxCFSVJd8/8MeauJ0x+Ta4KvqG2XAjB2vaT+YZSo8Wr4OZy5eV9dyZ15IIQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-CeKSyD+qYscT9uOuPJeXzsQqO8wdOKPjsr6TRI0uD3OXeKfZ++QBywKJfzYMIn5qNNbrKIxoc1+lhVZqMCpdaw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-S7t/ntT28m9KTteqe5974dSXa9UgZL5FzZnhLa6+HNvEwJi3I026JExPHNsPKMDanXKd4jspZ1EcMFp93sCZ+w==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-It0pLBD0rzrGlgf4BsweinDCNnZCsu1KKtmN2cbaZVqA3JB6i/m2SCnrww/plwR7GqZrUPoE7fpBXAoVM1/2YA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-fTn7AT8ohQMd7yUvy/LZlGCrGr+wdZlWzn80UYAVnVmwX0CkXNIJ2FivqyTBFVuIJb6H3iIVYsk9pTebmxAb6Q==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-6qfPYTR9CQpK/6o9+e8Kv8lfnVFYTY7x+PAnvU00+nfSTPnBLjmqZaWwP5O6DIqPj6F8U/651w9lnN1uitISaQ==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-cqn+9UZlNhkzywCde0Qnn64+DvrneOw63CGt2l49gIlPpROoy3XZ4NxpsSAq2coyeFYzYCc4Yt5zym0Sw4MTfA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-ojhvqeG+B2wdOPhDonifLvcPUs1Qqs4RvAkWHB8W+FSEHbEeujpsZPM4stdWhyYfSYgwS4Tdhag31yCKsaGOQg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-8dRbxg1l7NmevWCg21XjkBaA5iUmwInnKzOS2CUO/SKDRYpncrZt0vPcVDg61KiQJ+jzixrxuEoYm5UadQwIWA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-YbzTyrcsd3hAuKfnzJWpshM0aafXYVMYYoWMLzD0OKXFHurQL1beIRCdzn3QWJFc7PYu5opN8KKcBWuYiroNdg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-FMwUBAikT2x1waTYFb5BmDqM6l+5u3DUkcLcGUeQRXUlp49llUjDPJ7lNgi2RbWoDKlNGk1uaMs4+TfDzCsdJA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-gjHdQG7gLRo3dm0CmTGoLsYRuKY3g8Yo1xhGVrvrm3eFaEuBL9mHxt0/qHKY6Qe9glPqa8yI6i495ohmD9+Y4w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-rztxFHm0e6ZyTVut5NOIDypktJuJmgxi9pXg3FZLCPdQpxyoRGzZAC09jAopN53n8bxfyGt6Fq7uYWlPiSx4GQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-22zDOId553j1wLn1C6+WYM9NYOpsnhd3t4TAf9PmvjVXrue6UF/epzSR29AYQSFHUHcYXu36lskCxIcWxZ7diw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-GOfCqW7YBw2quGeJX9iMT2N/rgZqH5iE46DTlie3KCMLYhlu8ZbD4Vx1NAuIc6RG31cyvcwTbo8oXt4OUOqCfg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-LG+VKRVjQ7iZlR3ho7/1eZVZ2qiJYoE0HdR2EApvPHY34ppK27+mAUsRqcADzvmRSutGEKzVqAbZh9b5WY/8KQ==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-uy0CwGFb9UBJyud3t9DTNTohncZKKxaL0adsA+/sQ1lRt88qv6fZlOfWj3zH+s9H8RlreDQNmnWVp0R7Ooqb1w==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-h73OQVRs+Ay9kWrhAYpTRn4yMyC8nfA70aZ8/PwFXp9O1/DWZJ1MlTCBmVjx+Sj2LAxxgsd/G/TeyAoXPkIubQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-3P4sEcwTUuEigYuuqjNhEaUrmuPHlivRosmDqi8FcyXUq+IydBBKScEnaYcyA+84paS7088o4hany+tRNb/ThQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-4xPcgSqKvOTxIdDI13lLD1VRLx0NmkLypyo5D/JiwE+2kAeHQ8UkePaUl7DvKY/lBfUPZe1kTXfg3SAGixa05A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-1aPEbl8CyJK+JaSKp5aKGXTptfU+4MqLN1cKeXehibb+ujjrOnsaaDbS2z24l8ygCSSbgiWNtc0AtWoKzGl5Tw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-rONsf1CL1LudPVWGETZGgpj24qCwk2EAWnqWz/7j0O8See6scf8qIq6UW7l8GbDite7Tk/lxdviasIc0uGgf/A==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-b1vqxy7kPh3D3nUatLiYFptmTFwokSJp+sqFB1FqNeh6WglDsriuescHjRdLaTY5cpHzPjo04BE4/X7aRARf4Q==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-d0F3uDzq3Ryg/aHBa1nQ77YgW685Z02u225+r4LIROdY1jxU7WGNu21XnWGEkqmweIfPesmY0ID8M8JJM+iiRg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-fgKQBYlDxpda86MWKOQg93vdwLooITudikNPBMX/638+QTG7kisG7XoKV1PQ5XRTumuSfPiXwYrPJ8XJPqFfbw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-q72+P/5K/etIJ7i44gfUlVZ8HdDLQmZM3jpUB4g99j//go9aoCG8SoejTvK4+ADG+K5yIUTKokQxHgpQ6GnZLQ==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-Meqyq0cWoi3shkYQ/2zMp7/E+OOxS5xh7RFFUOufOj7RcndaDH4R39fNehsEycG+o7VueXQjTDHX5cuQKo9cwA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-P2++Mp5MRKsbdEz0ASwZBTgNxGIkpqw4ZUtkLmtrgYBssE3k9zAXmWym7Cxxh/tNMLjts0pW4GmAlUOF88Fezw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-pnwWF6BmcbhLGZ3r9AciEZPHRRqeYA42LQgd6RiEdIAX850b0bPoR/K2L9Z9Cmr5eU++WvFm1h6xDSLyps13pw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-/DENzVfc/S4AQR3uzbfjOaKlCnFuc6VSfJ+6gn6gOvLBaJUZkY8AFk23wy3EG+pWoRG3vOw5JTcSmdfy4wLZlg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-529Vmw1f44/cSFtaSgglHfpk9GsgfMx67M2Pd9V4lp07UohhGLnIbWi93tesF8f3f6DVa83HDHZVcoi+tcrqPw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-ffSHBDXQWHJgdwVr/RXGN14oWzi8/X3SHBInJ3R7manAbvYIZci/4I/27AgKgClpeeEbVhvQLLGGsg3gwwUw9g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-v/Vou2NCp4TaHuqcmyHwD6tbS9ZeEB8UNpOGiNashSl+oe30PXELQZAPo0jUyhEEFpQXlPv9mLKw3GFwOeZVVQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-MApSYkGqzNYA5S52PAqJ+ZHy2re/aXG40VILlRDHR+iPW2dsbkIYnU+lr9yNJzHR5R5QWabkGFayMv6S1/3G9Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-UCaLlw6ZA2+CvbTvpT0M0FVHbOiuetvKknr0po864jG5PrlO2rHT3WzmlN4a98Qf9yl2Gdc5LtuwmDVwcfT9ug==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-3g+TIZdlRu0q8LysEyMfysFgwdl64/7PlJm4sJtpPTeuj/H9p/5jjNv2ZWSC6aeS1GvLkNiTx1uvi8goegnIHA==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-HSXS98H8g4asFOGfCIQ9l1v0jMvyn/tVFfMXu+WSkZbImUeIFefdwrwx8yfGDFUwD0HdDyTFZ9Yn5+R/xc1Jfg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-lq9MTTn6lEggJ8mDssvdPHv+ucCoiIRWsHnG08vd3awZRz7hYDGR316ErjMNuMR4zHXZbV/RGaR43piBuL2YGA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-9kjJVJV9nq3uPmGfLhduXZzd7s7mgG2j+p+/Iy6vUeRz9N1Q9S7tcukj/2M+IVEuR2Hkah+9dbZVhNmexKr9eg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-9/vesepyIPjLIY0LbP8DLAt1S/UKFPEihEIj22IRRPIRw61uHqtPXDloV/q5Hkq+JzEvM0NEdC2+K7mhWv5NCw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-OgsUPS0XMjsEaQCE//fEBx6Z2nUl/jzXxD/fUmqM2tzxp7cuFadbMjYhKSiaHJBDgiWv44mJNZv1mZc1z+fjAw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-9Uq4uGjV5JxSB8VxQq5gxCGkUpcxPb1o/Aj8m3RYj4xbUIh/aDSor31rzeUj55CoVcn/Kf7ohEjdEHJ5ql05MA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-FTc3titT6ZCr0H0JcgoGWzWB+xRwdXWkOV+pwNo+K78zIXQFJWCQQfo6LAUfLvDZlqxozxkaM+hDrrQpISALhA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-HmujtEOwQ8rUdz5IA6lKobfdkeTQk4NBpH3WF4JmCzQiJ7q+FbOntqK3TMp0jofm0ARbH1k0N9NKj1tOIPfs/g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-lfR+ifWtlhM4/SIMEa8bLCyCYAg7vU+fARkRcO7/UgfLhMeSI3XQvwDEL3UxCmaFMQjHx+V8z93fA2wCD51rxg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-4XTkXjSpxSmfsAq4bDHhSR7M1njC1ue7f+wcOlS3VXMtA1flkIFgy5Sm90TvmTqcA9HP/a/1mKKFcavqgWsadA==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-mxKpkfZzMEG5FinMt16xeCtrP9fIgpuUrhabyZIezcllck70tCnJ+no5RMOiGegoa0RS8GlFfktgwbUNGda7gQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-0nnJLR+cYzOEufvCsbvVWS5THmeto3QSVRLsqT9acjWqSOsVSME9igsX+rfMTtHwe3AkMAI/hv1KA5ibVX7f3Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-L9Zqe07OOR5e5swhW80GVOVHVOazQzAFMUsQ0OvT1ROoV8GwWxopeLxaduvRIJ8mrrwojr1Qh9R+Wm/L9DNYBQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-fpPf42QaeHZvxz/UUKK9qxh/+X5aa+t2T1nLQ/BauV/oLIB/SFGJBMjATI1W1eWny42ecTSc7Gv9/kf9jA00zg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-8Lf+zLPZA7fdu9qZq58Avr+5Bpwhk4xpK0/IIH0LqXMmuq8yuNlKGdTmzC28kE0aQ28eBUyw+vR3kaUxf+zEmA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-7evuz2vNT26QtSOrb6cQox0Wt0flHz2Wh5gM184coNP5jSO6QovK+DndSubspM16rV4HwCwC3QF7J+zaZoIIGg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-z2V+omJ4hstb53weBUAQSR927a2xDBTDtzba1vZvMLSOciWju19guP17SS9dFd9chaImfskG2+lb11l9guRs0g==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-h0tHbJU0x63+AnO9cCbqhNSTlOMk3dLiFAHphyDtkNftCvWgeET2rMX1zXQBWQwz5FntPmG7dSIEWg4Ut8rGYw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-ZRzzqGejfhzYjJtelFev47nTRlByX23VkSJEMEEbnjm/GIkfAIaoii7zjFzye3Th61z3RODsLNcSIhz3v4ma/g==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-sTsPSr842hTtq2C/MKQS042QOBcGIqK/PwNiFxjtaqSOfTRL19wkJSVs/EU5t58vzvlbKMd8AF6a5k99eZUaIw==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-hBWzZdGL4XCxxsJ+mL9il/UZeCe1F/p8ifC46u4GpW/r+13LWdxm9DA6Gd9A/gX5IfltOE1CxWZoG8EXP1J5ug==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-rTyL3lw2ZL1vpbsSzptP4qLDiIJtolSB3oszZKkAcVSxTvP0Bq9a0tgod+TUkmX23TiB3mL1VyqyXVF8NR1KRg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-COCbrVk2ugW1L+vrn3GEkvbL7mR7yTjQokOfaIuhf07SliM4bt8c4WIL31akDAIKoUPoEiiXcJOLK4iFYdIaDw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-jL9lrxKrSgjqNxETbwOW6hsTqdaRA5o5qkekAtHL6L9u3QeEJpjGJC+c0nUhnYG/eAwZ2WxvQmD67RlIio9dbw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-3UNG8Dpxb3efcwjFkkA4Nll4tYuEsuSG0EV59yVBMWmWDQlqaYvtDHENNCsqpUWtCcRP7ovre5jVQMi0mC9+JQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-sT0KbIvmMRU0RaAKq44xzTIbva+egNuCzau5YfYY3Pliu1amV1RHnzO91zKQuAMTmSw2IwQyhZBCOmF8R9ABBA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-HjhumZ+SKvzN9TBRyJ+wivZGSz3OEYpQ0D+z99Kir00FJD7Lu+fIzkzN71xipPG0PNeo0PdI/GwPowdHl5qsfA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-mMy4VK39Aa1d5vjyRcB+rjOF3KmtYSbGVqHp2HjaU1ILtyUFPACNbL2wxhh4EeJwsYR3bqO/SjqYoPTTztJpZg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-31FlRjnxww15d9LbWL9ajqZFHrNZheOGkyt0V0QyzyJeTm/MIKY5p9A1QPbS/mFHYAuP4eilAM5mj5seZGUYFQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-6fAXC5Ei5R7V5vzWTzYldfMSe7vdleh9zjN4SzlY1gFn7DyV93RBHYNtxTK/nK+UsyT0pqNEYuLDrayIxtDnYA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-yGn04OHjVBBHhbutZdPGYjWIKHV7ezRBKheeeXB0739reyAGH2H0RbGvTN8jgjiUznUku/3os7h5xvq0sxb5Xw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-dQjz4BoZVg0FgRIJlASPN+xFYNFEQgMOyZBCfy3WnQQ25sWvO3EY/0ghcrz63NGOOf4pZzhv+ORmfNHOZf9/CQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-oKlkgoPWbrT7ReENkaZfN1PWj7NkDhU1Q9LHXa1O1fQqNZEeqkQ2hidjOlZptV/sE5BhEcAeCjjIl6vzIeLURg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-X1OVu+khvi00Q5MhUnXtdK0c2qogQh/Z8b823gIqWdnaK07bldBN4OzVnbzIqujBde0zfobtb1UN08lPXympUA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-6X+HPPT/dFsr5a98MsB98F2jrN4aGOAHCbGWyvaY7uyGJpoODgozPd0BiRHZqi6fHRn/ykEijsoBss9VDqYIfA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-+R4FLjcOxf6eLSu63UZE3HmUjIW7CH06cvmKzGcQJqq5OGCNK8JvUsFE8/3e+Hkc2kh0xE9tseS+OMJgYtoYOw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-a4S3oDY93J73dNmHnEwMl1AcYzlGFvNIJVN+oSzxGhSk4BNUnzY6Dk9tdNr3jDX07nD1xkvlQfW4su/FbY4wxw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-RrFHAtC7aMzZfsR9yplzGghvWgdiWwSe2Z6cYW1eRSH1eaI8IgnTfFhImh/g0WPRSN7NO9jAbculHUD4oN6CLQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-5n4z/cUu4Vn9Zw7EwuL80Rb1SQky6sc5D0jDYO3AtU5dVCGZ1rIJxN77NQBHiJXGv8GYRfIJRoJs2ygUXRHSnw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-55D8bJbUr4+6XaFTAJwxGuXlSEhfWacs9XcTkC62G281Uow/G4vck0fxV7SfiQkBBGHoCojdsnWrYSvlCBJNJQ==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-hwO5tTllyX69qeI+ttGWCIrlE/LgpMz1COGGQ8wWB94G7T/pF9OfL5emLxlDjc2bhiosh9vNTBH9qY15RYIAGw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-d8wsGl6/ky+iPXXbt5PI+1G8JX7Bz5ZAcIElHlhiMsM5hzCwnEjGWfgLooRc8TaMPpSB1n+tnqLrvkkiidgOqA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-JikxGQ5jGAcZZuxnzf6ptRDZaxJatrDFe8jjs8Wk11ZOB2rgpPIWbKgKkbMsZ6ASJhDgNRdaG4bMMKoR1JUodQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-k8idppU/2PjuWd2tu1XSdu8+LVHh51wvcmoBkfNsi9S25GUc3IDdqbSA1xYujo06i1PKxuZuFc3rereRP6SuHg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-oSSes+mvNzDaym1veBppTyKtZpFyDssRwATN7vdMcRweFw0ubVPJCpo5fnFmqLxG5U54PABrIy9jJUa68blhHw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-vrYBDLGltQrZMJWtbvAFQBeYujFs/Brpp+xDZItgOVagbwx05jUefqJrg30PcxjPt098q+pEWk7aLtA/Ty258A==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-JYLW2MD/llna3yW+KiNO/GglWgNfGxelfDP8JeTA3Uz2Dj5yEWxk3kPRuea+Ud3yGTvOiElYwYtSjvrHLyRLyw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-53kUyhDQiE9I8ZDbtpVxLc6lDUQ6SqMkSUn++jeneKeLdR0Xhx7TnzB+NwLdjOVcWEeBVJViLunqp6Ij4HwsYw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-qbBF9p9k1i1UFBini4zHBOYZc07teaa0pAXhK8aBEg5FbxShR0z43npXyUKYF6YHVfiYQ5S8r4WsWKDusjUm0g==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-uJ7PTAL7HBslM0w+JvoIRZcVsCDHTEder6FaYchvyhmmU1ilGCbRDZjHMWgHdTt8txG0Pa5bCst39S5nAe6RMw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-wnf58a8gyniOGvNkVqOnzTxJ2Wq4iOqYLtNj3Gy+axG8LCDEGBptPEBixCvTx3cO8klwAvvBCOvPJa7NaGcDNA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-CNtglGAP/SKABSb4xfF6E0NCIcRyiYcQHcrTcEqTQUwMhBAKQAE6VKI0cSBDxK4KZ4q6kdSMi+U9VqbtEN8A5w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-cP2ujIMhlAkvwoJC+iQgBQl3GzXeVfUZjUSwMt9iXqfwPBIg+g7gNSobee0IK7DQcBKitcnWRY4qvHA+MloJUQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-D16SlkHg+PLAlOas6xJY+AgrwTtNXZUiiQ63oRhHcpSML1rZy1qhQ48QFxL4JxIIIEKwuEkjdM4sR713v00tng==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-aYNS5Y8Lgs7o5OON76iQOEMsAIE/DC5V6TTT6zziS/SdfoZO+UqIDn2ZKTovwRjjjM9Ruvd7GLXRDnN4D9aJWg==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-glZLNFOtJCPTyF0Eh7U7Sn+cbwvKJMZVmGWTHKaUcjdIYWE78E2GJ4G4n3EewhG/ReOtSesgQqfOn6rrgBldvw==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-Gm2ctdapd4yqa3G6irUQ266+VWJiFIkNxxJO/xYX72QO0fs9w8IEKdwWSUyWFwxMOMv5x06yeSfNaV2jmOF22g==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-2NQXwyay1NP0sXzaaK+UJZZg7VVLAWuWXyp1hzl1WirnbKnUKsAkdxDPJ3JuJvqVs1qlBJY0yVpSvUvr/B7H1w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-G22Wybh3xwG4wgkciWLOXF1V2Qh/hO541/K7biCBopPtWy1HKSlWckyRks1HoDofqYeeaU7wu2n//G0ntewlPA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-wtUMMCC+J+ztAqRTjsz35BoogZ2HLVsnJNMlEl/iPCpTo6CeEV+g0kHipGX1JE88y7hx9EsvEymqoQHarHESlw==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-6KI2quzQCrqmb8gCzhKd5+N8E8SUMtp3YQCZVUbYV1MBr+uIuoPsxxJ8cV+uAzXNjYA2naqdQdayMG5qUw8nLw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-4YFeWbR8+q3t+CwVd5JNWwElyxTtpGt4ZBQBURm0jb7oyp6kTrNPBAa5Z8L6SqbSF911KPPyUZI1KZokgdszbA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-KVSNM7gXfb01Fr/bftCHOGCcuGJyWKMHPITAE1qjjRDETp4MkBhitYYX/UXs6bxQKFpc5/nivuqwqa7dcxbENw==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-9JX+dN1fTOZ23/xixAFq118j1vJdEKOgdkDUbQkD4wa2mVsD6DlzkwNJtbXuTOUS8GS/JzFizjtk6ZyQgd+s+w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-mfuow256kK9eYtZA/Wam7iZxDSK9wwOKs9gAWB+9+oZZLHEsVMmYLfKDRXf7LBpoSi+dtjiMD7LfV39zrtqKNQ==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-0vDJk7pmOVh7iDxUqThgOzPWgtm0v4YIMJ+WH83YzO+8a90UQzIMjgNZ4//XcxpSCLw3jjeVYUkeV015RpsZKQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-Sp78xXJg9HvC7jVd2D0f+B7Lq0JnvJ0vgz6MrdgbLU/mLZP88g6wqIr7aYkRHwc2P5OkUvVtM26lG7AQIPzYGA==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-eekHcrEWDUQavHB6rJGt08F7F7Pxe88tdAemk8z/Hjxa9Tv5D4xX9rNcu0yWqZaz0Mxie/x+DwzxZlmtejqGMg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "11.0.0-preview.3.26207.106";
-        hash = "sha512-bwPLwq/rj4aHjoQjlk66i0UT/amMoQ9y1Ey66gRGzQyHZZZAuaFdPHkzM7JwyfvqPXTQkAMD+cixp0g7gNwo7Q==";
+        version = "11.0.0-preview.4.26230.115";
+        hash = "sha512-Ac0bFspfSo7zUxqHTDxeWufwcl+1DeYF1VGHQxc8wFqm0/0tEoOqxKbahD30WM0dm44Rd+u7vwavHdPbJLTmXg==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-preview.3";
+  release_11_0 = "11.0.0-preview.4";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-preview.3.26207.106";
+    version = "11.0.0-preview.4.26230.115";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-arm.tar.gz";
-        hash = "sha512-/sfiVEck3I4F24pFKjd4MidXLw1hHAADOb3U74QgYEVEYCKU+7spyRIze8smqiEW+2pCXvSkoUeey6Nk1pNS/Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-arm.tar.gz";
+        hash = "sha512-AwbmOVy021z4qo1OqQFpmN59n7goC8wBis75AMDiKvDbfpR12Na2HXHxdBh1RsvwiSV6XySgU27T0fwE1bOGQw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-arm64.tar.gz";
-        hash = "sha512-7wbJJQgr5bxq0P7AqzPP5HlfltWuJT35MOfM/6AXZD7cYlwn/C0mGeaU+bv2eOQxq51hQ2KqYW6PwYyORNbDHA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
+        hash = "sha512-Xnv3UDshBlV7bia+agcdU+kXvwQJckJsnJIk0DGSTCRMC8ssqPZ9AZTxsJnmUsKjWEoNk4rBlZi9pVjbpOOwOw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-x64.tar.gz";
-        hash = "sha512-YWlN4Oj3rExdqgOmo+2/mSQana5j2cAhU9kd+d9Fs/2y1UEgMNblL1LCdYLWNq2Ra1T/iadXjecka3c7/XZMBg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
+        hash = "sha512-9lntUC6iwjKd65xK5eM3k/e3O/1ZqkdGH4taGAhI3nWX4LFXpKqNBiebMWPVksY1lC56CYgMiyjKN26CPaFwnQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-musl-arm.tar.gz";
-        hash = "sha512-2GKewfZCwsZkUIDnG5Tkbb+WyPC4W17/9A7S5DNI2k6Ff+y4HvI2n/4fbeJq6DyQnGJRajvq6tR36hyaQFeVPw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-musl-arm.tar.gz";
+        hash = "sha512-StejwLqKnKPEzUfwyluifNSZTxMUGRhxdL5ONghbFEZEIhdegWEYE+oYkF66OYVBHs6+5pICpXOpvZ5WYs5GCQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-musl-arm64.tar.gz";
-        hash = "sha512-f9q1IpuptkEKR0a3VNptB1iD92ZRhWQ652OV6KRbPpjTE/TJ7kozVn5PwmadDmAUcSaohyghlYxp/nJCiPq0FQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-musl-arm64.tar.gz";
+        hash = "sha512-Y3omOM6wsS5ioOOcdeQK83LSHRSaC1J1iMmflMesSvhmLzjvb9vC3L7JILnF6oiBoAUh6AQxmdyqKP+LFBBn8A==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-linux-musl-x64.tar.gz";
-        hash = "sha512-uw5RT8FBh4FlTq6eOT4QOFPmZ+s0PjucSKqKkmbLwJX+bLAKxvdSEo8Fm+QlqH0RPI8sxvYPAeu17Bk/GGy3yg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-linux-musl-x64.tar.gz";
+        hash = "sha512-JXjaQaZuDwiEwHUTl4CgPcaWc4yVNT7suq+bx9/kuKt1iYrAr++3XgPKktJL8aLsq+ie/4UWHIm984qBUd3iVg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-osx-arm64.tar.gz";
-        hash = "sha512-chpOHW7SSvTiMoiXzFYgbXrri1hL8irvHQrhE44vKpYk1U40uIam2QHTnvylhtbptzA02EZmfjQ7NURXUeDgJA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
+        hash = "sha512-bkBhBnRoQrgJDgVuTui0T22iR4J/PlxaEHz1ztWEUJrTHGP9c0f691Ymwix6fI2D/oAbHX4VDbc12WJnOD6iwg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-osx-x64.tar.gz";
-        hash = "sha512-q1Sr28wzzVdPMh56SKh6EiHz4v6ShpTtAFPhZHXqCqywiRyDkpKt8DrK+bTzJyl/+fupvF5ufIX1lXjF5rch+A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
+        hash = "sha512-miv7b6QfPXfXnG6DR48Va31ca5cUATA6LrGBu8nVCLCtpRa7aHu4jFDvZbk/XDfYc1AGizl3jY2JZRUvtzxKVw==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-win-arm64.tar.gz";
-        hash = "sha512-y+YtmHRN03IY3iCXNOeAGh8SR1vph+41JNUm04xB0raj0Y5dsQcIrm7f23YfGMHLyAEYxNjdbCrAMdjTdm/TtQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-win-arm64.tar.gz";
+        hash = "sha512-XPMSKNGlU8MaGgRrPpEdHwpZP9jq+iPahqJyo6YIuURgFPAaNHcsofJcIx0yUwFiPtNwBU6NnUk620kbQ3fhFQ==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-win-x64.tar.gz";
-        hash = "sha512-YPsD/KKykHjDTJayQmbhVGoVpnVVcI4rLTDO8UCcf2z8lxzhv51GO/YDFTT+aubSZaF/ajXXy+x7oYcBtWNtwA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-win-x64.tar.gz";
+        hash = "sha512-qwHFvhJ09E8yTi1j3FBzCrD+t4HqXfQoK4MeffyeWJHomm+nuSLncPPhP6nFruOe5j0eYX/kWGIFTC6J9sQgkA==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.3.26207.106/aspnetcore-runtime-11.0.0-preview.3.26207.106-win-x86.tar.gz";
-        hash = "sha512-Ks48TEOf5K+mN+JAOZx8x+LSIB4mldOK5vza+gMuCojO4bGLADexLwoFfWM6dHF31nzg9j71Sj/lEbWS+DTDSA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-preview.4.26230.115/aspnetcore-runtime-11.0.0-preview.4.26230.115-win-x86.tar.gz";
+        hash = "sha512-Vdz2QyEfuYFBCS1N1vS4ekux+6p7anKhhEH+lGhS6IqAGwu39exqfd78tYyN5nMkI5TihCKN5qHUS5aICQDoaw==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-preview.3.26207.106";
+    version = "11.0.0-preview.4.26230.115";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-arm.tar.gz";
-        hash = "sha512-pV9APsVEunijRkEVPlmZJYL9IW/vmU9Qy+Mc8KAsfPgov3KujshjzgPfzki95CxGQckSNwBsprQQC7MaAHy+tw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-arm.tar.gz";
+        hash = "sha512-CJpVqPWz1HwCkw2rvzIS8GosfmMSIlYNactfnlNkLiGKQnmj4EJvQtYMv1xROqh1CFF71OF6r2pbc+yZ4W1r4g==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-arm64.tar.gz";
-        hash = "sha512-QTXXbJGgJGjO3FnJrHV7C+2x9Yk5F2Aq/d4qJiIaG4KP2q7+92SomqUyAR3Pv3hEc7d0DJK5lF+RJiV8MoSWnQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-arm64.tar.gz";
+        hash = "sha512-NUJukm6vqRHEWXepKakXMhjAeeKiPORE1d+/mzZtVcgOwoXmO0nnG3cdG6CVoPBNDMdn7fu1vKi6LHdiF9dPww==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-x64.tar.gz";
-        hash = "sha512-Qk3G2hG1tq0phI/qocAV2jRIqAr0q5U4MqjwUifK+LFtbvxPADtnXkfrI3ugXxVEBlUGye433ZnnAfXf1eCfOg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-x64.tar.gz";
+        hash = "sha512-r0Fq6t+HE8bbEsLQSB9BY9IQRhaQB8lvLJHjtJ0FtgLPXmI5FpbnKpWdkWt/R7loZngjFiLiytd+R57aYawyJg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-musl-arm.tar.gz";
-        hash = "sha512-uMBduqLNaeeds7uwC0DaBo8bdx2WBj4VxILCWTy7p3qHT8O0KifAz57wmZQFx3+i+k7auYu1OtHKbeZIxSseFw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-musl-arm.tar.gz";
+        hash = "sha512-LgM9A5TbtG5Al9RgWkWoFprbJAOpoL+1c6b2kullre7+OOs0QoDYirnHhBtjFkECSVoIQK3Kval87yIRe447mQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-musl-arm64.tar.gz";
-        hash = "sha512-FKB5PUYSxQsrBe0YgPhKsdOu4t7betE7d2OwADfAITsS9H6gGJ5SUpC4EsrXxZ/+bnfctpmMk+E8e9p3FuH27Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-musl-arm64.tar.gz";
+        hash = "sha512-jpaqfXQwdkl+dJjq1o+oeZ419587i0S4Ay8C859cETTxZFkCa4iLyJmsnb9sSJEzq9AlrRhmyE9uw6LUW4f5CA==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-linux-musl-x64.tar.gz";
-        hash = "sha512-yRDoYBC5t9UwuFtTMlYH4NmqDI1+UCgaTj/m+0hAGuEpWclg9D6/ZVQEhZRva3vdfmkf1041efgO85X9MmKDqg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-linux-musl-x64.tar.gz";
+        hash = "sha512-RE+lD0i3w4u9ZYkkV17xQMH0xhB2Ck2TR31kTVSAVDlTbjwxcQAuFSwzNB6BCFz7nMQzK/RFNPkDNb8D9NHNXA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-osx-arm64.tar.gz";
-        hash = "sha512-h8DGOlCEbb1uuzXtXlcD0fag7xGEXbe9lAFORo9UcmaAbDQMSE0bagy0VwCdlaK47gR/fbEdqQ8Nz4TygTy+0A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-arm64.tar.gz";
+        hash = "sha512-nYNE06waXEZk4RLBloKg3w76cAZLNSolUiwLkqDZJ674S4GYcGnouys+9a7E2Cu2wNEzFl+J4mIuDL2BKRnM4A==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-osx-x64.tar.gz";
-        hash = "sha512-vrGy7EPCRHRPD42q0Z1iLtqGrKVbE1LyUVOjf11olNBVDeqsUIFS0PP0qbKXypZX9eIJ5hZ5xZ5A+gZAMqkL7g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-osx-x64.tar.gz";
+        hash = "sha512-w84K19aT5Ve+wuDnOUl2YmET0xyIpilbeV3sHKkqvNlxGdhT2luU5FqZh1msPDYWRTQt1cfCQuezemsVz/UUgQ==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-win-arm64.tar.gz";
-        hash = "sha512-GucJVrbMmC+dQhZOLNxGMgGbEUSvRd0crqyTa/Pg/ljIHfBMyuM3CYPdGWS91FP+bOFS+P9NomcCfGT1JW+s4g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-win-arm64.tar.gz";
+        hash = "sha512-nnVLAX7GLlWDxFIPLSYAbRA9tKUO3+JsgVyAZdlVyYB5RWr2BFPK9AzZAczf5dsdnTWHqRiidGLPZ5ZwyjFY3w==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-win-x64.tar.gz";
-        hash = "sha512-uQQwLYqookMuCIm93BK/1m08OjujLhcc0c8g7pjiT3YL8L4eupwS0slL5+Ne5P7PlukyUH9GOhiJqH5U7H0MKw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-win-x64.tar.gz";
+        hash = "sha512-g3iXAfdbENSLG8Up0XA7hlyCysiPzjbQH7TZRs5RJ23fyXmiG60tDx+9E+VcrwRmUDA8oUbNB2ViKRwL/aovXQ==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.3.26207.106/dotnet-runtime-11.0.0-preview.3.26207.106-win-x86.tar.gz";
-        hash = "sha512-MTjK9HwozoQDhyDLctxoJ8eONpyLLQYhyxBbpwfauEJZz1JinCsnSn0Jj1YfeKSBKxnnlQd9k7YaWZGSuqLj8A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-preview.4.26230.115/dotnet-runtime-11.0.0-preview.4.26230.115-win-x86.tar.gz";
+        hash = "sha512-8bneJ1qPZNm4Stf/3d0dtzyddN2JrwZm1UjEiOzJZc5P6Ir2CwpaqmlDxxnay1Tb3vUAPWkKLkFwZRcKpx7q1w==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-preview.3.26207.106";
+    version = "11.0.100-preview.4.26230.115";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-arm.tar.gz";
-        hash = "sha512-8Wdgso1ktVy/qzAzFouiiB6SjICd/61olH2TJYIC3gG+AIKvLjYB3EyT43qPCZdMSzvJnZTt6I8vnqMySqYtMg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-arm.tar.gz";
+        hash = "sha512-AF6shOPhaq7rQ3fjuIKrnOOvB2c1ylqucjDE9hwYU2VDjQXk8FlFyNXDHO7TVuGEtV6P6wRrAdytZR6F/gkTyA==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-arm64.tar.gz";
-        hash = "sha512-lgL0cIMGlW2QJ39uydsJWDprRnpZWIuo+pWZQODCVZek5YUMP7xcUzvJxh/DxTMJsl5GSNii+ynFDrDfRlO4iA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-arm64.tar.gz";
+        hash = "sha512-8EiL/RfMnbtTz0OQUF/95Y79KGr42VmfU7bGUpkMcm3Pe7oEmZgqqeLZ/iII9DFm0UXsgKwmOXBHrhePKNDi8w==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-x64.tar.gz";
-        hash = "sha512-A6nmiA7NBzAaKuleTr6gDfdYqAhDaDyjo1xGFd8ySTE5/KjDuCCiKF6xVY7HGS39AIFlYIndDSJhOL3GuY5SGg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-x64.tar.gz";
+        hash = "sha512-9MdFGLyci5Kxj7rimceRaxbY/60PPhdo+3b4w7e0rTh1u4cYriMRCDMk+o1Y1q3PzD5K7Rd/JpQyty57Op3Yrg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-musl-arm.tar.gz";
-        hash = "sha512-j3IMukJ+JacaLbx9nRXhpdmCMzhz3N2uhMzGO/v9NZiuoazTcjnegupLe9Xj1vHC8FVPUPQNO8ZwIfjrX8XoFA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-musl-arm.tar.gz";
+        hash = "sha512-4zJLycLGfvLhCFDJ91LxLTKrJUi6tqSRRX+WXRigTQ0gskj4rGUzBy8m8qmH5vrQp8y+NwM3QbE9scTnE/bTXQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-musl-arm64.tar.gz";
-        hash = "sha512-goZIcjbXLoXlP1zF0ZJvL6qV9W05XrQEV1dgeHvAd0KnmThN67odgxp2KoTFTw40TPx4a9ehuvRc6lw16ldveg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-musl-arm64.tar.gz";
+        hash = "sha512-6bsTBQBxbOpEpfvTASsYf/hNkClHrd0Y9FP+zYOdhGh5zvq4lFvL6PDTPwcJL7GmVmBoUqdl5iDF2KHd2ssjOg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-linux-musl-x64.tar.gz";
-        hash = "sha512-cW56k/pBrVnNAw7QWakLaEYxs2vw7OZGRQUV35TKgVmH2Ikl4A6ygbzLl7/3FS5pJgqbgwyROBH0BSzERSxY0g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-linux-musl-x64.tar.gz";
+        hash = "sha512-jeruEzw8hobVyT9yGbiPJT05X3ZxfFa4cwEXU94/QE18jSmID7RVERUb335rfxJzJE+/G6EyaS/qwDg9rymLTA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-osx-arm64.tar.gz";
-        hash = "sha512-whvgDXbhNV4fiNXn94aBPpe1Yf2MwQQ1b86ic8hVOJ1Ccsjz4n3g8Ne3WVafLHg9QtGUWQ/6lZxGo//4MXRhlw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-arm64.tar.gz";
+        hash = "sha512-ZWgtu/rg941V6lJZhJOeDoAv1sDXINM6G1HQ30gIi94fuHCbU7VCFeZ87yYVmBQNjWD2pwZM8NfopaY5QWp+MA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-osx-x64.tar.gz";
-        hash = "sha512-A21Dhd/gYrwrI4URqEKslaFGJvZEAh6nkTEjs8dwgaOIzBWMtU3pYC1VAkSeQVm/TBGoYQalwSlEZWSW3jV6jg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-osx-x64.tar.gz";
+        hash = "sha512-jDZnR7tmeLCGE7ACYI1fK+5dE+yRdziy855ClUfeoXsHP+iQVNYzos8l1y01r0uv6Tqiel9xBuZ1RsgXfViBew==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-win-arm64.tar.gz";
-        hash = "sha512-3W31h+b/qQgYmzTdl5rAbjqFNYDuF0xQtXH0nRR3Yts0mDWPyXZdwGDZMVoBSV6UercBfnJ8T2rAbtOvXIQ7PA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-win-arm64.tar.gz";
+        hash = "sha512-/zVuRoMtC44Aw+bTm1QKtoNptLjJgiIX0TRiUMvWPwN4ekjMWrnBKBDGnPLtRhU9kaJG2ExqIi9kRfczlaHX+A==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-win-x64.tar.gz";
-        hash = "sha512-5+9TwHdzl3+fBX+AhydtzF6nucp9y2FbZrlxndHF1LEl4X1atFLn/Yl8ijzFiTgz5ihe3AcNgGNs/YeD8EYWmA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-win-x64.tar.gz";
+        hash = "sha512-M6qjPSbC/Run5JKiWOAi6S5pP4QyZ0PSgs2en/ERpKO/5p7xxuzSnVPxgrmT1YwSArwTcPKDy1dMXf/DAY7Cvg==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.3.26207.106/dotnet-sdk-11.0.100-preview.3.26207.106-win-x86.tar.gz";
-        hash = "sha512-k75u4Rp7BH01XpuiJ37DqnQfAwqoFApFdLE34OtC1TZhJGwwtsyAJoASKMavfxpzwRJXxnkKk+dD0QtNKFjWVw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-preview.4.26230.115/dotnet-sdk-11.0.100-preview.4.26230.115-win-x86.tar.gz";
+        hash = "sha512-EkuqB2Rk2XXJ2u2YSzbsjJ/BDuRGwAVTs0WRQIdOWl8rbKeICvtqxnfvR7/un7Ya/VoS8vAKa57SnXEozTv1eA==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/source/default.nix b/pkgs/development/compilers/dotnet/source/default.nix
index 88f33c851ac0..6326a357fa94 100644
--- a/pkgs/development/compilers/dotnet/source/default.nix
+++ b/pkgs/development/compilers/dotnet/source/default.nix
@@ -65,7 +65,7 @@ let
           releaseManifestFile
           tarballHash
           ;
-        bootstrapSdk = bootstrapSdk.unwrapped;
+        inherit bootstrapSdk;
         hasRuntime = false;
       }
     else
@@ -75,7 +75,7 @@ let
           tarballHash
           depsFile
           ;
-        bootstrapSdk = (buildDotnetSdk bootstrapSdkFile).sdk.unwrapped.overrideAttrs (old: {
+        bootstrapSdk = (buildDotnetSdk bootstrapSdkFile).sdk.overrideAttrs (old: {
           passthru = old.passthru or { } // {
             inherit artifacts;
           };
diff --git a/pkgs/development/compilers/dotnet/source/stage0.nix b/pkgs/development/compilers/dotnet/source/stage0.nix
index 38343233eb5e..e675be25c06e 100644
--- a/pkgs/development/compilers/dotnet/source/stage0.nix
+++ b/pkgs/development/compilers/dotnet/source/stage0.nix
@@ -153,8 +153,9 @@ let
 
                   [[ ! -e eng/PublishSourceBuild.props ]] ||
                     substituteInPlace eng/PublishSourceBuild.props \
-                      --replace-fail 'AfterTargets="Publish"' "" \
-                      --replace-fail 'AfterTargets="DiscoverArtifacts"' ""
+                      --replace-quiet 'AfterTargets="Publish"' "" \
+                      --replace-quiet 'AfterTargets="Execute"' "" \
+                      --replace-quiet 'AfterTargets="DiscoverArtifacts"' ""
                 '';
                 buildFlags = [
                   "--online"
@@ -179,6 +180,7 @@ let
                 trap 'rm -fr "$tmp"' EXIT
 
                 HOME=$tmp/.home
+                mkdir -p "$HOME"
                 cd "$tmp"
 
                 phases="''${prePhases[*]:-} unpackPhase patchPhase ''${preConfigurePhases[*]:-} \
diff --git a/pkgs/development/compilers/dotnet/source/stage1.nix b/pkgs/development/compilers/dotnet/source/stage1.nix
index 71cd8e8873e2..4e286f2475e1 100644
--- a/pkgs/development/compilers/dotnet/source/stage1.nix
+++ b/pkgs/development/compilers/dotnet/source/stage1.nix
@@ -22,7 +22,7 @@ let
 in
 (mkVMR {
   inherit releaseManifestFile tarballHash;
-  bootstrapSdk = stage0.sdk.unwrapped;
+  bootstrapSdk = stage0.sdk;
   hasRuntime = true;
 }).overrideAttrs
   (old: {
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 5213fe72c487..c731525ed342 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -157,7 +157,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     # set the sdk version in global.json to match the bootstrap sdk
-    sdk_version=$(HOME=$(mktemp -d) ${bootstrapSdk}/bin/dotnet --version)
+    sdk_version=$(${bootstrapSdk}/bin/dotnet --version)
     jq '(.tools.dotnet=$dotnet)' global.json --arg dotnet "$sdk_version" > global.json~
     mv global.json{~,}
 
@@ -361,13 +361,11 @@ stdenv.mkDerivation {
     in
     ''
       runHook preConfigure
-
       # The build process tries to overwrite some things in the sdk (e.g.
       # SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.
-      cp -Tr ${bootstrapSdk}/share/dotnet .dotnet
+      mkdir .dotnet
+      cp -r ${bootstrapSdk}/share/dotnet/* .dotnet/
       chmod -R +w .dotnet
-
-      export HOME=$(mktemp -d)
     ''
     + lib.optionalString (lib.versionAtLeast version "10") ''
       dotnet nuget add source "${bootstrapSdk.artifacts}"
@@ -434,12 +432,9 @@ stdenv.mkDerivation {
 
     # CLR_CC/CXX need to be set to stop the build system from using clang-11,
     # which is unwrapped
-    # dotnet needs to be in PATH to fix:
-    # src/sdk/eng/restore-toolset.sh: line 114: /nix/store/[...]-dotnet-sdk-9.0.100-preview.2.24157.14//.version: Read-only file system
     version= \
     CLR_CC=$(command -v clang) \
     CLR_CXX=$(command -v clang++) \
-    PATH=$PWD/.dotnet:$PATH \
       ./build.sh $buildFlags
 
     runHook postBuild
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 1e66c4dbd0de..855928718009 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -77,7 +77,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   installCheckPhase = ''
     runHook preInstallCheck
-    HOME=$(mktemp -d) $out/bin/dotnet --info
+    (
+      source ${./dotnet-setup-hook.sh}
+      $out/bin/dotnet --info
+    )
     runHook postInstallCheck
   '';
 
@@ -85,225 +88,230 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ln -s ${unwrapped.man} "$man"
   '';
 
-  passthru = unwrapped.passthru // {
-    inherit unwrapped;
-    tests =
-      let
-        mkDotnetTest =
-          {
-            name,
-            stdenv ? stdenvNoCC,
-            template,
-            lang ? null,
-            usePackageSource ? false,
-            build,
-            buildInputs ? [ ],
-            runtime ? finalAttrs.finalPackage.runtime,
-            runInputs ? [ ],
-            run ? null,
-            runAllowNetworking ? false,
-          }:
-          let
-            sdk = finalAttrs.finalPackage;
-            built = stdenv.mkDerivation {
-              name = "${sdk.name}-test-${name}";
-              buildInputs = [ sdk ] ++ buildInputs ++ lib.optional usePackageSource sdk.packages;
-              # make sure ICU works in a sandbox
-              propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
-              unpackPhase =
-                let
-                  unpackArgs = [
-                    template
-                  ]
-                  ++ lib.optionals (lang != null) [
-                    "-lang"
-                    lang
-                  ];
-                in
-                ''
-                  mkdir test
-                  cd test
-                  dotnet new ${lib.escapeShellArgs unpackArgs} -o . --no-restore
-                '';
-              buildPhase = build;
-              dontPatchELF = true;
-            };
-          in
-          # older SDKs don't include an embedded FSharp.Core package
-          if lang == "F#" && lib.versionOlder sdk.version "6.0.400" then
-            null
-          else if run == null then
-            built
-          else
-            runCommand "${built.name}-run"
-              (
-                {
-                  src = built;
-                  nativeBuildInputs = [ built ] ++ runInputs;
-                  passthru = {
-                    inherit built;
-                  };
-                }
-                // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && runAllowNetworking) {
-                  sandboxProfile = ''
-                    (allow network-inbound (local ip))
-                    (allow mach-lookup (global-name "com.apple.FSEvents"))
+  passthru =
+    unwrapped.passthru
+    // lib.optionalAttrs (unwrapped ? artifacts) {
+      inherit (unwrapped) artifacts;
+    }
+    // {
+      inherit unwrapped;
+      tests =
+        let
+          mkDotnetTest =
+            {
+              name,
+              stdenv ? stdenvNoCC,
+              template,
+              lang ? null,
+              usePackageSource ? false,
+              build,
+              buildInputs ? [ ],
+              runtime ? finalAttrs.finalPackage.runtime,
+              runInputs ? [ ],
+              run ? null,
+              runAllowNetworking ? false,
+            }:
+            let
+              sdk = finalAttrs.finalPackage;
+              built = stdenv.mkDerivation {
+                name = "${sdk.name}-test-${name}";
+                buildInputs = [ sdk ] ++ buildInputs ++ lib.optional usePackageSource sdk.packages;
+                # make sure ICU works in a sandbox
+                propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
+                unpackPhase =
+                  let
+                    unpackArgs = [
+                      template
+                    ]
+                    ++ lib.optionals (lang != null) [
+                      "-lang"
+                      lang
+                    ];
+                  in
+                  ''
+                    mkdir test
+                    cd test
+                    dotnet new ${lib.escapeShellArgs unpackArgs} -o . --no-restore
                   '';
-                  __darwinAllowLocalNetworking = true;
-                }
-              )
-              (
-                lib.optionalString (runtime != null) ''
-                  export DOTNET_ROOT=${runtime}/share/dotnet
-                ''
-                + run
-              );
+                buildPhase = build;
+                dontPatchELF = true;
+              };
+            in
+            # older SDKs don't include an embedded FSharp.Core package
+            if lang == "F#" && lib.versionOlder sdk.version "6.0.400" then
+              null
+            else if run == null then
+              built
+            else
+              runCommand "${built.name}-run"
+                (
+                  {
+                    src = built;
+                    nativeBuildInputs = [ built ] ++ runInputs;
+                    passthru = {
+                      inherit built;
+                    };
+                  }
+                  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && runAllowNetworking) {
+                    sandboxProfile = ''
+                      (allow network-inbound (local ip))
+                      (allow mach-lookup (global-name "com.apple.FSEvents"))
+                    '';
+                    __darwinAllowLocalNetworking = true;
+                  }
+                )
+                (
+                  lib.optionalString (runtime != null) ''
+                    export DOTNET_ROOT=${runtime}/share/dotnet
+                  ''
+                  + run
+                );
 
-        mkConsoleTests =
-          lang: suffix: output:
-          let
-            # Setting LANG to something other than 'C' forces the runtime to search
-            # for ICU, which will be required in most user environments.
-            checkConsoleOutput = command: ''
-              output="$(LANG=C.UTF-8 ${command})"
-              [[ "$output" =~ ${output} ]] && touch "$out"
-            '';
+          mkConsoleTests =
+            lang: suffix: output:
+            let
+              # Setting LANG to something other than 'C' forces the runtime to search
+              # for ICU, which will be required in most user environments.
+              checkConsoleOutput = command: ''
+                output="$(LANG=C.UTF-8 ${command})"
+                [[ "$output" =~ ${output} ]] && touch "$out"
+              '';
 
-            mkConsoleTest =
-              { name, ... }@args:
-              mkDotnetTest (
-                args
-                // {
-                  name = "console-${name}-${suffix}";
-                  template = "console";
-                  inherit lang;
-                }
-              );
-          in
-          lib.recurseIntoAttrs {
-            run = mkConsoleTest {
-              name = "run";
-              build = checkConsoleOutput "dotnet run";
-            };
+              mkConsoleTest =
+                { name, ... }@args:
+                mkDotnetTest (
+                  args
+                  // {
+                    name = "console-${name}-${suffix}";
+                    template = "console";
+                    inherit lang;
+                  }
+                );
+            in
+            lib.recurseIntoAttrs {
+              run = mkConsoleTest {
+                name = "run";
+                build = checkConsoleOutput "dotnet run";
+              };
 
-            publish = mkConsoleTest {
-              name = "publish";
-              build = "dotnet publish -o $out/bin";
-              run = checkConsoleOutput "$src/bin/test";
-            };
+              publish = mkConsoleTest {
+                name = "publish";
+                build = "dotnet publish -o $out/bin";
+                run = checkConsoleOutput "$src/bin/test";
+              };
 
-            self-contained = mkConsoleTest {
-              name = "self-contained";
-              usePackageSource = true;
-              build = "dotnet publish --use-current-runtime --sc -o $out";
-              runtime = null;
-              run = checkConsoleOutput "$src/test";
-            };
+              self-contained = mkConsoleTest {
+                name = "self-contained";
+                usePackageSource = true;
+                build = "dotnet publish --use-current-runtime --sc -o $out";
+                runtime = null;
+                run = checkConsoleOutput "$src/test";
+              };
 
-            single-file = mkConsoleTest {
-              name = "single-file";
-              usePackageSource = true;
-              build = "dotnet publish --use-current-runtime -p:PublishSingleFile=true -o $out/bin";
-              runtime = null;
-              run = checkConsoleOutput "$src/bin/test";
-            };
+              single-file = mkConsoleTest {
+                name = "single-file";
+                usePackageSource = true;
+                build = "dotnet publish --use-current-runtime -p:PublishSingleFile=true -o $out/bin";
+                runtime = null;
+                run = checkConsoleOutput "$src/bin/test";
+              };
 
-            ready-to-run = mkConsoleTest {
-              name = "ready-to-run";
-              usePackageSource = true;
-              build = "dotnet publish --use-current-runtime -p:PublishReadyToRun=true -o $out/bin";
-              run = checkConsoleOutput "$src/bin/test";
+              ready-to-run = mkConsoleTest {
+                name = "ready-to-run";
+                usePackageSource = true;
+                build = "dotnet publish --use-current-runtime -p:PublishReadyToRun=true -o $out/bin";
+                run = checkConsoleOutput "$src/bin/test";
+              };
+            }
+            // lib.optionalAttrs finalAttrs.finalPackage.hasILCompiler {
+              aot = mkConsoleTest {
+                name = "aot";
+                stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
+                usePackageSource = true;
+                buildInputs = [
+                  zlib
+                ]
+                ++ lib.optionals stdenv.hostPlatform.isDarwin [
+                  swiftPackages.swift
+                  darwin.ICU
+                ];
+                build = ''
+                  dotnet restore -p:PublishAot=true
+                  dotnet publish -p:PublishAot=true -o $out/bin
+                '';
+                runtime = null;
+                run = checkConsoleOutput "$src/bin/test";
+              };
             };
-          }
-          // lib.optionalAttrs finalAttrs.finalPackage.hasILCompiler {
-            aot = mkConsoleTest {
-              name = "aot";
-              stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
-              usePackageSource = true;
-              buildInputs = [
-                zlib
-              ]
-              ++ lib.optional stdenv.hostPlatform.isDarwin [
-                swiftPackages.swift
-                darwin.ICU
+
+          mkWebTest =
+            lang: suffix:
+            mkDotnetTest {
+              name = "web-${suffix}";
+              template = "web";
+              inherit lang;
+              build = "dotnet publish -o $out/bin";
+              runtime = finalAttrs.finalPackage.aspnetcore;
+              runInputs = [
+                expect
+                curl
               ];
-              build = ''
-                dotnet restore -p:PublishAot=true
-                dotnet publish -p:PublishAot=true -o $out/bin
+              run = ''
+                expect <<"EOF"
+                  set status 1
+                  spawn $env(src)/bin/test
+                  proc abort { } { exit 2 }
+                  expect_before default abort
+                  expect -re {Now listening on: ([^\r]+)\r} {
+                    set url $expect_out(1,string)
+                  }
+                  expect "Application started. Press Ctrl+C to shut down."
+                  set output [exec curl -sSf $url]
+                  if {$output != "Hello World!"} {
+                    send_error "Unexpected output: $output\n"
+                    exit 1
+                  }
+                  send \x03
+                  expect_before timeout abort
+                  expect eof
+                  catch wait result
+                  exit [lindex $result 3]
+                EOF
+                touch $out
               '';
-              runtime = null;
-              run = checkConsoleOutput "$src/bin/test";
+              runAllowNetworking = true;
             };
+        in
+        unwrapped.passthru.tests or { }
+        // {
+          version = testers.testVersion {
+            package = finalAttrs.finalPackage;
+            command = "HOME=$(mktemp -d) dotnet " + (if type == "sdk" then "--version" else "--info");
           };
+        }
+        // lib.optionalAttrs (type == "sdk") {
+          buildDotnetModule = lib.recurseIntoAttrs (
+            (pkgs.appendOverlays [
+              (self: super: {
+                dotnet-sdk = finalAttrs.finalPackage;
+                dotnet-runtime = finalAttrs.finalPackage.runtime;
+              })
+            ]).callPackage
+              ../../../test/dotnet/default.nix
+              { }
+          );
 
-        mkWebTest =
-          lang: suffix:
-          mkDotnetTest {
-            name = "web-${suffix}";
-            template = "web";
-            inherit lang;
-            build = "dotnet publish -o $out/bin";
-            runtime = finalAttrs.finalPackage.aspnetcore;
-            runInputs = [
-              expect
-              curl
-            ];
-            run = ''
-              expect <<"EOF"
-                set status 1
-                spawn $env(src)/bin/test
-                proc abort { } { exit 2 }
-                expect_before default abort
-                expect -re {Now listening on: ([^\r]+)\r} {
-                  set url $expect_out(1,string)
-                }
-                expect "Application started. Press Ctrl+C to shut down."
-                set output [exec curl -sSf $url]
-                if {$output != "Hello World!"} {
-                  send_error "Unexpected output: $output\n"
-                  exit 1
-                }
-                send \x03
-                expect_before timeout abort
-                expect eof
-                catch wait result
-                exit [lindex $result 3]
-              EOF
-              touch $out
-            '';
-            runAllowNetworking = true;
+          console = lib.recurseIntoAttrs {
+            # yes, older SDKs omit the comma
+            cs = mkConsoleTests "C#" "cs" "Hello,?\\ World!";
+            fs = mkConsoleTests "F#" "fs" "Hello\\ from\\ F#";
+            vb = mkConsoleTests "VB" "vb" "Hello,?\\ World!";
           };
-      in
-      unwrapped.passthru.tests or { }
-      // {
-        version = testers.testVersion {
-          package = finalAttrs.finalPackage;
-          command = "HOME=$(mktemp -d) dotnet " + (if type == "sdk" then "--version" else "--info");
-        };
-      }
-      // lib.optionalAttrs (type == "sdk") {
-        buildDotnetModule = lib.recurseIntoAttrs (
-          (pkgs.appendOverlays [
-            (self: super: {
-              dotnet-sdk = finalAttrs.finalPackage;
-              dotnet-runtime = finalAttrs.finalPackage.runtime;
-            })
-          ]).callPackage
-            ../../../test/dotnet/default.nix
-            { }
-        );
 
-        console = lib.recurseIntoAttrs {
-          # yes, older SDKs omit the comma
-          cs = mkConsoleTests "C#" "cs" "Hello,?\\ World!";
-          fs = mkConsoleTests "F#" "fs" "Hello\\ from\\ F#";
-          vb = mkConsoleTests "VB" "vb" "Hello,?\\ World!";
-        };
-
-        web = lib.recurseIntoAttrs {
-          cs = mkWebTest "C#" "cs";
-          fs = mkWebTest "F#" "fs";
+          web = lib.recurseIntoAttrs {
+            cs = mkWebTest "C#" "cs";
+            fs = mkWebTest "F#" "fs";
+          };
         };
-      };
-  };
+    };
 })
