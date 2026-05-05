From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] coqPackages.interval: guard version check
Date: Tue, 05 May 2026 13:49:27 +0000
Message-ID: <516870.patch.6411f2a7df77@nixpkgs.nixlore.dev>
In-Reply-To: <516870@nixpkgs.nixlore.dev>
References: <516870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516870/commits/6411f2a7df779a3548f5ffd7782bdcdefef77800
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids nasty error when trying to get non existing intervals.

(cherry picked from commit ea3d37aec1813397cdf419fa57a9260d23a3f613)
---
 pkgs/development/coq-modules/interval/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index a0f65d94e37c..bc1b7aca9894 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -65,7 +65,9 @@ mkCoqDerivation rec {
       mathcomp-boot
       mathcomp-fingroup
     ]
-    ++ lib.optionals (lib.versions.isGe "4.2.0" defaultVersion) [ gnuplot_qt ];
+    ++ lib.optionals (defaultVersion != null && lib.versions.isGe "4.2.0" defaultVersion) [
+      gnuplot_qt
+    ];
   useMelquiondRemake.logpath = "Interval";
   mlPlugin = true;
   enableParallelBuilding = true;
