From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bs-manager.depotdownloader: Update dotnet to 10
Date: Fri, 27 Nov 2026 05:54:36 +0000
Message-ID: <593980.patch.435b27e34c53@nixpkgs.nixlore.dev>
In-Reply-To: <593980@nixpkgs.nixlore.dev>
References: <593980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593980/commits/435b27e34c538cc028703059e4ad33d4da9d16f5
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bs/bs-manager/depotdownloader/default.nix       | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bs-manager/depotdownloader/default.nix b/pkgs/by-name/bs/bs-manager/depotdownloader/default.nix
index a093c2041d3a..19ff08e9a55a 100644
--- a/pkgs/by-name/bs/bs-manager/depotdownloader/default.nix
+++ b/pkgs/by-name/bs/bs-manager/depotdownloader/default.nix
@@ -16,10 +16,19 @@ buildDotnetModule {
     hash = "sha256-qC9EakT1tu8NNwbmj7HmYgcIoEUlMRRHNGnKggVNDgk=";
   };
 
+  postPatch = ''
+    substituteInPlace global.json \
+      --replace-fail '"version": "9.0.100"' \
+      '"version": "${dotnetCorePackages.sdk_10_0.version}"'
+    substituteInPlace DepotDownloader/DepotDownloader.csproj \
+      --replace-fail '<TargetFramework>net9.0</TargetFramework>' \
+      '<TargetFramework>net10.0</TargetFramework>'
+  '';
+
   projectFile = "DepotDownloader.sln";
   nugetDeps = ./deps.json;
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
-  dotnet-runtime = dotnetCorePackages.runtime_9_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
   meta = {
     description = "Fork of DepotDownloader to be used by BSManager";
