From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nvibrant: passthru.srcAttrs.open-gpu: fix postCheckout CWD and use leaveDotGit = false
Date: Mon, 07 Dec 2026 02:00:06 +0000
Message-ID: <598551.patch.b6c31124d161@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/b6c31124d161269c511732c4cd853f9bf2f9a31d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvibrant/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
index f7b3c00abcf1..ae04809276d8 100644
--- a/pkgs/by-name/nv/nvibrant/package.nix
+++ b/pkgs/by-name/nv/nvibrant/package.nix
@@ -44,8 +44,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
         # the build phase, so instead we generate patches for each version
         # upgrade before .git is removed and apply them incrementally
         fetchTags = true;
+        leaveDotGit = false;
         postCheckout = ''
-          cd $out
+          pushd $out
 
           while IFS= read -r tag; do
             echo "adding $tag"
@@ -71,7 +72,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
           done < SOURCE_TAGS
           unset prev_tag
 
-          rm -rf .git
+          popd
         '';
       };
     };
