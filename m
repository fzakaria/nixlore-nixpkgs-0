From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] msbuild-structured-log-viewer: remove no longer necessary RuntimeIdentifiers flag
Date: Mon, 16 Mar 2026 22:35:19 +0000
Message-ID: <500537.patch.2385025a62c3@nixpkgs.nixlore.dev>
In-Reply-To: <500537@nixpkgs.nixlore.dev>
References: <500537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500537/commits/2385025a62c38ee50ac090def1b350fbe78936b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1601ed3039e3a29d99e6518fe521455537e18e5c)
---
 pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
index dff35062c69d..b7715c6c05f5 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
@@ -29,9 +29,6 @@ buildDotnetModule (finalAttrs: {
   projectFile = [ "src/StructuredLogViewer.Avalonia/StructuredLogViewer.Avalonia.csproj" ];
   nugetDeps = ./deps.json;
 
-  # HACK: Clear out RuntimeIdentifiers that's set in StructuredLogViewer.Avalonia.csproj, otherwise our --runtime has no effect
-  dotnetFlags = [ "-p:RuntimeIdentifiers=" ];
-
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
     copyDesktopItems
