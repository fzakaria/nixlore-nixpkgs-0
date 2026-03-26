From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/release: always add config.driver to `allDrivers`
Date: Thu, 26 Mar 2026 11:54:31 +0000
Message-ID: <503721.patch.924ddc550817@nixpkgs.nixlore.dev>
In-Reply-To: <503721@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721/commits/924ddc550817799a55ffd12f95310e622e2344cb
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 0fcc22981be5..2778972742c9 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -59,7 +59,7 @@ let
         callTest =
           config:
           if attrNamesOnly then
-            hydraJob config.test
+            hydraJob config.driver
           else
             {
               ${system} = hydraJob config.driver;
