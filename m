From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] r2modman: cleanup dependencies after build
Date: Mon, 24 Aug 2026 12:53:10 +0000
Message-ID: <556060.patch.818245e4e77a@nixpkgs.nixlore.dev>
In-Reply-To: <556060@nixpkgs.nixlore.dev>
References: <556060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556060/commits/818245e4e77a84d6336fadcb50771311f4dd7241
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r2/r2modman/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 154abfc533a4..b76cb41e396b 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -70,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     pnpm quasar build --mode electron --skip-pkg
 
+    # Remove unecessary devDependencies only required at build time.
+    pnpm prune --prod
+
     runHook postBuild
   '';
 
