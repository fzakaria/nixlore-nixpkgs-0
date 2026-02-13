From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatztv: disable TreatWarningsAsErrors
Date: Fri, 13 Feb 2026 17:23:29 +0000
Message-ID: <490167.patch.e7f4cb626bca@nixpkgs.nixlore.dev>
In-Reply-To: <490167@nixpkgs.nixlore.dev>
References: <490167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490167/commits/e7f4cb626bcaf60ea7199b945cb164b61bfa0905
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sets TreatWarningsAsErrors=true with AnalysisLevel=latest-Recommended,
which causes build failures when newer SDK versions introduce additional
diagnostics (e.g. CA1873 in .NET 10).
---
 pkgs/by-name/er/ersatztv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 93751595aa6a..3687ea3e6e3a 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -32,6 +32,8 @@ buildDotnetModule rec {
     "ErsatzTV.Scanner"
   ];
   nugetDeps = ./nuget-deps.json;
+
+  dotnetFlags = [ "-p:TreatWarningsAsErrors=false" ];
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
 
