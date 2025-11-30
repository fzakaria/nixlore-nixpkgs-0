From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zunit: workaround GitHub repo archive directory missing with forceFetchGit instead of deepClone
Date: Sun, 30 Nov 2025 14:17:31 +0000
Message-ID: <466576.patch.2e919d34231e@nixpkgs.nixlore.dev>
In-Reply-To: <466576@nixpkgs.nixlore.dev>
References: <466576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466576/commits/2e919d34231e53c3c32f536b3279fde70970f396
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zunit/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zu/zunit/package.nix b/pkgs/by-name/zu/zunit/package.nix
index 501aad737c02..7c3a51561fe7 100644
--- a/pkgs/by-name/zu/zunit/package.nix
+++ b/pkgs/by-name/zu/zunit/package.nix
@@ -17,8 +17,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "zunit-zsh";
     repo = "zunit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GkBewb795piCaniZJZpGEZFhKaNs8p8swV5z34OegPY=";
-    deepClone = true; # Needed in order to get "tests" folder
+    hash = "sha256-kXgJjD7N9pUIk57g/EEXZ8ADypuVO+Vyj8ssgwOzVCg=";
+    # The "tests" folder is missing in GitHub-provided download archives.
+    # work around with `git clone`.
+    # https://github.com/orgs/community/discussions/180774
+    forceFetchGit = true;
   };
 
   strictDeps = true;
