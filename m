From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/formats: toml format type is not nullable
Date: Thu, 18 Dec 2025 10:40:45 +0000
Message-ID: <471967.patch.cbcce89d8c69@nixpkgs.nixlore.dev>
In-Reply-To: <471967@nixpkgs.nixlore.dev>
References: <471967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471967/commits/cbcce89d8c692e4364dfb32e2f3878f2cba38436
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 4a81c1319463..14ca988e9c49 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -487,7 +487,10 @@ optionalAttrs allowAliases aliases
     { }:
     json { }
     // {
-      type = mkStructuredType { typeName = "TOML"; };
+      type = mkStructuredType {
+        typeName = "TOML";
+        nullable = false;
+      };
 
       generate =
         name: value:
