From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] tests.dotnet.cross-target: stop hiding dotnet output
Date: Wed, 20 May 2026 17:48:39 +0000
Message-ID: <522311.patch.2c02c099120e@nixpkgs.nixlore.dev>
In-Reply-To: <522311@nixpkgs.nixlore.dev>
References: <522311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522311/commits/2c02c099120eb2c6da881d4df1c2303e59188469
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09e729e4c272763226bb6da4ba417c33310bdfeb)
---
 pkgs/test/dotnet/cross-target/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/dotnet/cross-target/default.nix b/pkgs/test/dotnet/cross-target/default.nix
index 1dfa75aade88..21c4780bff25 100644
--- a/pkgs/test/dotnet/cross-target/default.nix
+++ b/pkgs/test/dotnet/cross-target/default.nix
@@ -59,7 +59,8 @@ let
 
       installPhase = ''
         runHook preInstall
-        dotnet run > $out
+        dotnet run
+        touch "$out"
         runHook postInstall
       '';
     };
