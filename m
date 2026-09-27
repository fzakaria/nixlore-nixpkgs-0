From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] azure-functions-core-tools: fix `func init` for dotnet runtimes
Date: Sun, 27 Sep 2026 12:48:11 +0000
Message-ID: <567478.patch.8eb4b0d88fe1@nixpkgs.nixlore.dev>
In-Reply-To: <567478@nixpkgs.nixlore.dev>
References: <567478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567478/commits/8eb4b0d88fe149685de16e1326e1101d7249f6ad
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.NET runtimes used specific NuGet packages for their templates.
Without `createInstallableNugetSource` set to `true`, we instead created
stub `.nupkgs` that didn't contain the required template files, which
caused `func init` to fail.
---
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 33f3daf1de8f..d2718eda8098 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -94,4 +94,17 @@
         '';
       }
     );
+
+  # The following packages are used by azure-functions-core-tools to provide templates for creating new functions projects.
+  "Microsoft.Azure.Functions.Worker.ItemTemplates" =
+    package: package.overrideAttrs { createInstallableNugetSource = true; };
+
+  "Microsoft.Azure.Functions.Worker.ProjectTemplates" =
+    package: package.overrideAttrs { createInstallableNugetSource = true; };
+
+  "Microsoft.Azure.WebJobs.ItemTemplates" =
+    package: package.overrideAttrs { createInstallableNugetSource = true; };
+
+  "Microsoft.Azure.WebJobs.ProjectTemplates" =
+    package: package.overrideAttrs { createInstallableNugetSource = true; };
 }
