From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonarr: fix darwin sandbox build
Date: Sun, 20 Sep 2026 07:21:00 +0000
Message-ID: <565157.patch.2a9ff9070e64@nixpkgs.nixlore.dev>
In-Reply-To: <565157@nixpkgs.nixlore.dev>
References: <565157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565157/commits/2a9ff9070e6498069edeb51f8677402bb5895565
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 8b6835eb8131..c7c2e752eda3 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -147,6 +147,11 @@ buildDotnetModule {
     "src/NzbDrone.Test.Common/Sonarr.Test.Common.csproj"
   ];
 
+  # https://github.com/NixOS/nixpkgs/pull/491217
+  dotnetTestFlags = lib.optionals stdenvNoCC.buildPlatform.isDarwin [
+    "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+  ];
+
   dotnetFlags = [
     "--property:TargetFramework=net8.0"
     "--property:EnableAnalyzers=false"
