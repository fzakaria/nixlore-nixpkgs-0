From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] R: prepend instead of overriding TCLLIBPATH
Date: Mon, 17 Aug 2026 16:50:45 +0000
Message-ID: <553675.patch.99e50baea214@nixpkgs.nixlore.dev>
In-Reply-To: <553675@nixpkgs.nixlore.dev>
References: <553675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553675/commits/99e50baea214cf0c046c9cd841ba26a3aebf6028
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r/R/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index 7cafdb44c34f..70231a68e495 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -163,8 +163,8 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + ''
     )
-    echo >>etc/Renviron.in "TCLLIBPATH=${tk}/lib"
-    echo >>etc/Renviron.in "TZDIR=${tzdata}/share/zoneinfo"
+    echo >>etc/Renviron.in 'TCLLIBPATH="${tk}/lib ''${TCLLIBPATH}"'
+    echo >>etc/Renviron.in 'TZDIR=${tzdata}/share/zoneinfo'
   '';
 
   installTargets = [
