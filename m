From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] pdm: fix makeWrapperArgs
Date: Thu, 08 Oct 2026 18:09:19 +0000
Message-ID: <571813.patch.4f87a3889cea@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/4f87a3889cea0593c357a4df4d095ae1715c5b8b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdm/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 7e61971f5038..61a5d40c1b05 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -69,7 +69,11 @@ python.pkgs.buildPythonApplication rec {
     ]
     ++ httpx.optional-dependencies.socks;
 
-  makeWrapperArgs = [ "--set PDM_CHECK_UPDATE 0" ];
+  makeWrapperArgs = [
+    "--set"
+    "PDM_CHECK_UPDATE"
+    "0"
+  ];
 
   # Silence network warning during pypaInstallPhase
   # by disabling latest version check
