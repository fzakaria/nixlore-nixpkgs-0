From: "samfundev" <samdinner@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grayjay: fix version in UI
Date: Sun, 27 Sep 2026 00:16:24 +0000
Message-ID: <567292.patch.8d36a44f0b41@nixpkgs.nixlore.dev>
In-Reply-To: <567292@nixpkgs.nixlore.dev>
References: <567292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567292/commits/8d36a44f0b41d4ea9ca63b46a063753a0e7405f4
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 1de247f231af..b485b8cedc83 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -117,6 +117,10 @@ buildDotnetModule (finalAttrs: {
     "Grayjay.Engine/Grayjay.Engine.Tests/Grayjay.Engine.Tests.csproj"
   ];
 
+  dotnetBuildFlags = [
+    "-p:AssemblyVersion=1.${version}.0.0"
+  ];
+
   nugetDeps = ./deps.json;
 
   dotnet-sdk = dotnetCorePackages.sdk_9_0 // {
