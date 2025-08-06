From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigen: fix bdcsvd
Date: Wed, 06 Aug 2025 15:28:35 +0000
Message-ID: <431482.patch.58376e1f1d07@nixpkgs.nixlore.dev>
In-Reply-To: <431482@nixpkgs.nixlore.dev>
References: <431482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431482/commits/58376e1f1d079ac0f41515ce26801d442f691e61
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ei/eigen/package.nix b/pkgs/by-name/ei/eigen/package.nix
index eaa298848184..898f83d2d136 100644
--- a/pkgs/by-name/ei/eigen/package.nix
+++ b/pkgs/by-name/ei/eigen/package.nix
@@ -20,6 +20,14 @@ stdenv.mkDerivation {
     ./include-dir.patch
   ];
 
+  # ref. https://gitlab.com/libeigen/eigen/-/merge_requests/977
+  # This was merged upstream and can be removed on next release
+  postPatch = ''
+    substituteInPlace Eigen/src/SVD/BDCSVD.h --replace-fail \
+      "if (l == 0) {" \
+      "if (i >= k && l == 0) {"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
