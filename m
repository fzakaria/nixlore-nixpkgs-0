From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] dotnet{,-sdk{,_6,_7,_8,_9,_10,_11},-runtime{,_6,_7,_8,_9,_10,_11},-aspnetcore{,_6,_7,_8,_9,_10,_11}}: move aliases to aliases.nix
Date: Sun, 05 Jul 2026 19:16:02 +0000
Message-ID: <538754.patch.af84fe487269@nixpkgs.nixlore.dev>
In-Reply-To: <538754@nixpkgs.nixlore.dev>
References: <538754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538754/commits/af84fe487269ae5fcee4630768a5816b3e744794
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/top-level/aliases.nix      | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix | 25 -------------------------
 2 files changed, 21 insertions(+), 25 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dc787313796c..687c1289d269 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -667,6 +667,27 @@ mapAliases {
   done = throw "'done' has been removed as it was marked discontinued upstream since April 2024"; # Added 2026-02-07
   dontgo403 = throw "`dontgo403` has been renamed to `nomore403`"; # Added 2026-05-24
   dontRecurseIntoAttrs = warnAlias "dontRecurseIntoAttrs has been removed from pkgs, use `lib.dontRecurseIntoAttrs` instead" lib.dontRecurseIntoAttrs; # Added 2025-10-30
+  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_8_0; # Added 2026-07-05
+  dotnet-aspnetcore_6 = dotnetCorePackages.aspnetcore_6_0-bin; # Added 2026-07-05
+  dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0-bin; # Added 2026-07-05
+  dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0; # Added 2026-07-05
+  dotnet-aspnetcore_9 = dotnetCorePackages.aspnetcore_9_0; # Added 2026-07-05
+  dotnet-aspnetcore_10 = dotnetCorePackages.aspnetcore_10_0; # Added 2026-07-05
+  dotnet-aspnetcore_11 = dotnetCorePackages.aspnetcore_11_0; # Added 2026-07-05
+  dotnet-runtime = dotnetCorePackages.runtime_8_0; # Added 2026-07-05
+  dotnet-runtime_6 = dotnetCorePackages.runtime_6_0-bin; # Added 2026-07-05
+  dotnet-runtime_7 = dotnetCorePackages.runtime_7_0-bin; # Added 2026-07-05
+  dotnet-runtime_8 = dotnetCorePackages.runtime_8_0; # Added 2026-07-05
+  dotnet-runtime_9 = dotnetCorePackages.runtime_9_0; # Added 2026-07-05
+  dotnet-runtime_10 = dotnetCorePackages.runtime_10_0; # Added 2026-07-05
+  dotnet-runtime_11 = dotnetCorePackages.runtime_11_0; # Added 2026-07-05
+  dotnet-sdk = dotnetCorePackages.sdk_8_0; # Added 2026-07-05
+  dotnet-sdk_6 = dotnetCorePackages.sdk_6_0-bin; # Added 2026-07-05
+  dotnet-sdk_7 = dotnetCorePackages.sdk_7_0-bin; # Added 2026-07-05
+  dotnet-sdk_8 = dotnetCorePackages.sdk_8_0; # Added 2026-07-05
+  dotnet-sdk_9 = dotnetCorePackages.sdk_9_0; # Added 2026-07-05
+  dotnet-sdk_10 = dotnetCorePackages.sdk_10_0; # Added 2026-07-05
+  dotnet-sdk_11 = dotnetCorePackages.sdk_11_0; # Added 2026-07-05
   dotnetenv = throw "'dotnetenv' has been removed because it was unmaintained in Nixpkgs"; # Added 2025-07-11
   dotnetfx35 = throw "'dotnetfx35' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
   dotnetfx40 = throw "'dotnetfx40' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b79c366b144e..f8a41eac8c11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -390,31 +390,6 @@ with pkgs;
 
   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet { });
 
-  dotnet-sdk_6 = dotnetCorePackages.sdk_6_0-bin;
-  dotnet-sdk_7 = dotnetCorePackages.sdk_7_0-bin;
-  dotnet-sdk_8 = dotnetCorePackages.sdk_8_0;
-  dotnet-sdk_9 = dotnetCorePackages.sdk_9_0;
-  dotnet-sdk_10 = dotnetCorePackages.sdk_10_0;
-  dotnet-sdk_11 = dotnetCorePackages.sdk_11_0;
-
-  dotnet-runtime_6 = dotnetCorePackages.runtime_6_0-bin;
-  dotnet-runtime_7 = dotnetCorePackages.runtime_7_0-bin;
-  dotnet-runtime_8 = dotnetCorePackages.runtime_8_0;
-  dotnet-runtime_9 = dotnetCorePackages.runtime_9_0;
-  dotnet-runtime_10 = dotnetCorePackages.runtime_10_0;
-  dotnet-runtime_11 = dotnetCorePackages.runtime_11_0;
-
-  dotnet-aspnetcore_6 = dotnetCorePackages.aspnetcore_6_0-bin;
-  dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0-bin;
-  dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
-  dotnet-aspnetcore_9 = dotnetCorePackages.aspnetcore_9_0;
-  dotnet-aspnetcore_10 = dotnetCorePackages.aspnetcore_10_0;
-  dotnet-aspnetcore_11 = dotnetCorePackages.aspnetcore_11_0;
-
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_8_0;
-
   inherit (dotnetCorePackages)
     buildDotnetModule
     buildDotnetGlobalTool
