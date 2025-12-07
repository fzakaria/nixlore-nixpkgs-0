From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zunit: workaround GitHub repo archive directory missing with forceFetchGit instead of deepClone
Date: Sun, 07 Dec 2025 13:44:31 +0000
Message-ID: <468680.patch.acacc4662c9e@nixpkgs.nixlore.dev>
In-Reply-To: <468680@nixpkgs.nixlore.dev>
References: <468680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468680/commits/acacc4662c9e8c6ab2bc7f5f42886846b1ec1198
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e919d34231e53c3c32f536b3279fde70970f396)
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
