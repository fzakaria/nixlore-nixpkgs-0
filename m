From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] whisparr_3: drop redundant dotnetTestFlags
Date: Mon, 23 Nov 2026 08:54:20 +0000
Message-ID: <592026.patch.e2789b9c9d55@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/e2789b9c9d5529338e34f39b64b2c94a669e2551
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index fa27d9012a07..6880988901cf 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -91,11 +91,6 @@ buildDotnetModule (finalAttrs: {
     "src/NzbDrone.Update.Test/Whisparr.Update.Test.csproj"
   ];
 
-  # https://github.com/NixOS/nixpkgs/pull/491217
-  dotnetTestFlags = lib.optionals stdenvNoCC.buildPlatform.isDarwin [
-    "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
-  ];
-
   testFilters = [
     "TestCategory!=IntegrationTest"
     "TestCategory!=ManualTest"
