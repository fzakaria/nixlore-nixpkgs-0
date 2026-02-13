From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openra: patch to build with .NET 8 (from EOL .NET 6)
Date: Fri, 13 Feb 2026 22:44:22 +0000
Message-ID: <490249.patch.773dbb3e131a@nixpkgs.nixlore.dev>
In-Reply-To: <490249@nixpkgs.nixlore.dev>
References: <490249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490249/commits/773dbb3e131acf51ce8c596744b7feac47322c17
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release-20250330 still targets net6.0, which went EOL in
November 2024. The bleed engine already uses .NET 8.

Patch Directory.Build.props to retarget net6.0 -> net8.0. The code
uses C# language version 9, which is compatible with .NET 8. Build
tested on x86_64-linux with no errors (only deprecation warnings
for SYSLIB0051, which also appear in the bleed build).

Related: https://github.com/NixOS/nixpkgs/issues/326335
---
 pkgs/games/openra/build-engine.nix            | 6 ++++++
 pkgs/games/openra/engines/release/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
index a4dc0faf3aa1..7d03e94caa1f 100644
--- a/pkgs/games/openra/build-engine.nix
+++ b/pkgs/games/openra/build-engine.nix
@@ -35,6 +35,12 @@ buildDotnetModule {
 
   nugetDeps = engine.deps;
 
+  # Retarget from net6.0 to net8.0 (net6.0 is EOL)
+  postPatch = ''
+    substituteInPlace Directory.Build.props \
+      --replace-fail ">net6.0<" ">net8.0<"
+  '';
+
   useAppHost = false;
 
   dotnetFlags = [ "-p:Version=0.0.0.0" ]; # otherwise dotnet build complains, version is saved in VERSION file anyway
diff --git a/pkgs/games/openra/engines/release/default.nix b/pkgs/games/openra/engines/release/default.nix
index 5dfc9b0ad12c..9c30d3d0bba6 100644
--- a/pkgs/games/openra/engines/release/default.nix
+++ b/pkgs/games/openra/engines/release/default.nix
@@ -5,5 +5,5 @@ buildOpenRAEngine {
   version = "20250330";
   hash = "sha256-chWkzn/NLZh2gOua9kE0ubRGjGCC0LvtZSWHBgXKqHw=";
   deps = ./deps.json;
-  dotnet-sdk = dotnetCorePackages.sdk_6_0-bin;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
 }
