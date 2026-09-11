From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] elftool: fix cross compile
Date: Fri, 11 Sep 2026 18:46:31 +0000
Message-ID: <562365.patch.fc4b96f9ec3b@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/fc4b96f9ec3ba753ffc2c1e7f05de7b55720ca68
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/el/elftool/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elftool/package.nix b/pkgs/by-name/el/elftool/package.nix
index 50808853d60f..01375abaef51 100644
--- a/pkgs/by-name/el/elftool/package.nix
+++ b/pkgs/by-name/el/elftool/package.nix
@@ -19,7 +19,10 @@ stdenv.mkDerivation {
   # Needed to fix `collect2: error: ld returned 1 exit status`
   env.NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
 
-  makeFlags = [ "CC=c++" ];
+  makeFlags = [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    "CC=c++"
+  ];
 
   installPhase = ''
     runHook preInstall
