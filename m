From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wiseunpacker: build with .NET 10
Date: Thu, 26 Nov 2026 21:45:50 +0000
Message-ID: <593867.patch.d222ecc7551c@nixpkgs.nixlore.dev>
In-Reply-To: <593867@nixpkgs.nixlore.dev>
References: <593867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593867/commits/d222ecc7551c58c77de8ef48b712ff0d120d1bca
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiseunpacker/deps.json   | 10 ----------
 pkgs/by-name/wi/wiseunpacker/package.nix |  6 +++---
 2 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wi/wiseunpacker/deps.json b/pkgs/by-name/wi/wiseunpacker/deps.json
index 0af9b6ec7103..0c2e041a86a6 100644
--- a/pkgs/by-name/wi/wiseunpacker/deps.json
+++ b/pkgs/by-name/wi/wiseunpacker/deps.json
@@ -44,19 +44,9 @@
     "version": "3.3.0",
     "hash": "sha256-Y0kVti0n9xzdekSMGAwATkgSIN4dYX2ZiJMXl6gXdqA="
   },
-  {
-    "pname": "System.Buffers",
-    "version": "4.6.1",
-    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
-  },
   {
     "pname": "System.IO.Hashing",
     "version": "11.0.0",
     "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.6.3",
-    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   }
 ]
diff --git a/pkgs/by-name/wi/wiseunpacker/package.nix b/pkgs/by-name/wi/wiseunpacker/package.nix
index d47efbd518f7..02c3ad4ac9e4 100644
--- a/pkgs/by-name/wi/wiseunpacker/package.nix
+++ b/pkgs/by-name/wi/wiseunpacker/package.nix
@@ -16,10 +16,10 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-7TKXGI3XO4oLIZCD21xOpxD5bZKiI6Qk+pyLdzo+kQ8=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
-  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
+  dotnetFlags = [ "-p:TargetFramework=net10.0" ];
 
   nugetDeps = ./deps.json;
 
