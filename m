From: "Amelia Dobis" <amelia.dobis@princeton.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added strictDeps flag
Date: Fri, 21 Aug 2026 15:39:39 +0000
Message-ID: <555107.patch.f5b91e30f338@nixpkgs.nixlore.dev>
In-Reply-To: <555107@nixpkgs.nixlore.dev>
References: <555107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555107/commits/f5b91e30f3387301912853dd8b371ed25e6bc1d4
X-GitHub-Login: dobios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firrtl2/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firrtl2/package.nix b/pkgs/by-name/fi/firrtl2/package.nix
index 3ec9c5a08e2d..5262d2758f07 100644
--- a/pkgs/by-name/fi/firrtl2/package.nix
+++ b/pkgs/by-name/fi/firrtl2/package.nix
@@ -10,7 +10,11 @@
 stdenv.mkDerivation rec {
   pname = "firrtl2";
   version = "6.0.0";
-  scalaVersion = "2.13"; # pin, for determinism
+  scalaVersion = "2.13";
+
+  # Required by CI
+  strictDeps = true;
+  __structuredAttrs = true;
 
   deps = stdenv.mkDerivation {
     pname = "${pname}-deps";
