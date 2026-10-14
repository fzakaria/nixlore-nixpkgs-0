From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sonarr: 4.0.19.2979 -> 4.0.20.3014
Date: Wed, 14 Oct 2026 17:15:31 +0000
Message-ID: <574071.patch.477544bd6958@nixpkgs.nixlore.dev>
In-Reply-To: <574071@nixpkgs.nixlore.dev>
References: <574071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574071/commits/477544bd6958300f9fd7a030fb9417dbf9b05084
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92270594a141f6724f72ccd064ec6e4b68623d53)
---
 pkgs/by-name/so/sonarr/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index a6d1a5c00089..8b6835eb8131 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -21,7 +21,7 @@
   applyPatches,
 }:
 let
-  version = "4.0.19.2979";
+  version = "4.0.20.3014";
   # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
   # the already patched lockfile to `fetchYarnDeps`.
   src = applyPatches {
@@ -29,14 +29,10 @@ let
       owner = "Sonarr";
       repo = "Sonarr";
       tag = "v${version}";
-      hash = "sha256-hYO7I1zaBSYgobd8GvIx/sWyRzflXMFjnnPB21pm4wQ=";
+      hash = "sha256-XEGGcrMAZd/9ta02QlMQD2nwogJSgNCBswlYwyMTRzo=";
     };
     postPatch = ''
       mv src/NuGet.Config NuGet.Config
-
-      # error CS0104: 'IPNetwork' is an ambiguous reference between 'Microsoft.AspNetCore.HttpOverrides.IPNetwork' and 'System.Net.IPNetwork'
-      substituteInPlace src/NzbDrone.Host/Startup.cs \
-        --replace-fail 'IPNetwork' 'Microsoft.AspNetCore.HttpOverrides.IPNetwork'
     '';
     patches = lib.optionals (lib.versionOlder version "5.0") [
       # Prerequisite for .NET 8 patches, some commits
