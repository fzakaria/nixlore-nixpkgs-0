From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coost: fix broken update script
Date: Fri, 10 Oct 2025 14:26:49 +0000
Message-ID: <450689.patch.c5fba2ca605b@nixpkgs.nixlore.dev>
In-Reply-To: <450689@nixpkgs.nixlore.dev>
References: <450689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450689/commits/c5fba2ca605b82bdffd28a6be269d5c982b180b9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coost/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coost/package.nix b/pkgs/by-name/co/coost/package.nix
index e3ccf660a240..e27524414864 100644
--- a/pkgs/by-name/co/coost/package.nix
+++ b/pkgs/by-name/co/coost/package.nix
@@ -40,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ];
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    allowedVersions = "^[0-9]";
+  };
 
   meta = with lib; {
     description = "Tiny boost library in C++11";
