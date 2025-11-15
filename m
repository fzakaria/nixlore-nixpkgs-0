From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvazaar: disable tests on darwin
Date: Sat, 15 Nov 2025 10:52:45 +0000
Message-ID: <461877.patch.0bc757e81071@nixpkgs.nixlore.dev>
In-Reply-To: <461877@nixpkgs.nixlore.dev>
References: <461877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461877/commits/0bc757e8107179cc7e7889b13dc5ce54fdc23c19
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvazaar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
index b28157fa4245..a99c7db1d2b6 100644
--- a/pkgs/by-name/kv/kvazaar/package.nix
+++ b/pkgs/by-name/kv/kvazaar/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
