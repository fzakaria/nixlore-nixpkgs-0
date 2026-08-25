From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-hook: fix substitution of null runtime
Date: Tue, 25 Aug 2026 14:29:57 +0000
Message-ID: <556420.patch.1311a5e1ba69@nixpkgs.nixlore.dev>
In-Reply-To: <556420@nixpkgs.nixlore.dev>
References: <556420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556420/commits/1311a5e1ba692cd38ecb80d710be359e94519ff9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages explitly use `dotnet-runtime = null` when outputting
self-contained executables.  This results in the hook script containing:

  dotnetRuntime=@dotnetRuntime@
---
 pkgs/build-support/dotnet/build-dotnet-module/hook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hook/default.nix
index e1f7cd816719..58a89b855e70 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/default.nix
@@ -9,7 +9,7 @@
 makeSetupHook {
   name = "dotnet-hook";
   substitutions = {
-    dotnetRuntime = dotnet-runtime;
+    dotnetRuntime = lib.defaultTo "" dotnet-runtime;
     wrapperPath = lib.makeBinPath [
       which
       coreutils
