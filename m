From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/test/config-nix-unit: use builtins.path with stable name
Date: Thu, 07 May 2026 17:17:37 +0000
Message-ID: <517762.patch.3eec0ac0dcfb@nixpkgs.nixlore.dev>
In-Reply-To: <517762@nixpkgs.nixlore.dev>
References: <517762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517762/commits/3eec0ac0dcfb134f12d0150887dcace0a135c707
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index fe62c0d45612..50a5cf2527ed 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -139,7 +139,12 @@ in
       ''
         export HOME=$TMPDIR
         nix-unit --eval-store "$HOME" ${./config-nix-unit.nix} \
-          --arg nixpkgsPath "${../..}"
+          --arg nixpkgsPath "${
+            builtins.path {
+              path = pkgs.path;
+              name = "source";
+            }
+          }"
         mkdir $out
       '';
 
