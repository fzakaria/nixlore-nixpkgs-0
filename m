From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] whisparr_2: drop redundant dotnetTestFlags
Date: Mon, 23 Nov 2026 08:54:19 +0000
Message-ID: <592026.patch.226221fe1c13@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/226221fe1c13d1671503db353537c468b3877609
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_2/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
index d9b177ccc24a..51445149122f 100644
--- a/pkgs/by-name/wh/whisparr_2/package.nix
+++ b/pkgs/by-name/wh/whisparr_2/package.nix
@@ -90,11 +90,6 @@ buildDotnetModule (finalAttrs: {
     "src/Whisparr.Http.Test/Whisparr.Http.Test.csproj"
   ];
 
-  # https://github.com/NixOS/nixpkgs/pull/491217
-  dotnetTestFlags = lib.optionals stdenvNoCC.buildPlatform.isDarwin [
-    "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
-  ];
-
   testFilters = [
     "TestCategory!=IntegrationTest"
     "TestCategory!=ManualTest"
