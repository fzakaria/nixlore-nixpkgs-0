From: "bernelius" <bob@bernelius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] recyclarr: add /m:1 to dotnetInstallFlags to fix MSB3021 race condition
Date: Thu, 09 Jul 2026 21:49:54 +0000
Message-ID: <540119.patch.ba7f19c4461b@nixpkgs.nixlore.dev>
In-Reply-To: <540119@nixpkgs.nixlore.dev>
References: <540119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540119/commits/ba7f19c4461b5fb83248ba78ec378d745e752090
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recyclarr/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index 455bdff775ff..d3e93d234291 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -42,6 +42,10 @@ buildDotnetModule (finalAttrs: {
     "/m:1"
   ];
 
+  dotnetInstallFlags = [
+    "/m:1"
+  ];
+
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
