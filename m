From: "Aurelia" <git@acuteaura.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitversion: drop
Date: Wed, 03 Sep 2025 10:38:49 +0000
Message-ID: <439800.patch.b087f2ca8beb@nixpkgs.nixlore.dev>
In-Reply-To: <439800@nixpkgs.nixlore.dev>
References: <439800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439800/commits/b087f2ca8beb44e97a2e1fc5e97121cad0821099
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build produces broken binary, maintainer unresponsive

https://github.com/NixOS/nixpkgs/issues/425327
---
 pkgs/by-name/gi/gitversion/package.nix | 22 ----------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gitversion/package.nix

diff --git a/pkgs/by-name/gi/gitversion/package.nix b/pkgs/by-name/gi/gitversion/package.nix
deleted file mode 100644
index 943aa50eaa2c..000000000000
--- a/pkgs/by-name/gi/gitversion/package.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  buildDotnetGlobalTool,
-}:
-
-buildDotnetGlobalTool rec {
-  pname = "dotnet-gitversion";
-  nugetName = "GitVersion.Tool";
-  version = "6.3.0";
-
-  nugetHash = "sha256-gtkD+egl9zAfJ4ZsOwb7u82IhBabjBFxU+nv9yQ1HHQ=";
-
-  meta = {
-    description = "From git log to SemVer in no time";
-    homepage = "https://gitversion.net/";
-    changelog = "https://github.com/GitTools/GitVersion/releases/tag/${version}";
-    downloadPage = "https://github.com/GitTools/GitVersion";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux ++ lib.platforms.windows ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ acesyde ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06decd7bd8db..680b858e9df7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1032,6 +1032,7 @@ mapAliases {
     topGit = top-git;
   }; # Added 2021-01-14
   github-copilot-cli = throw "'github-copilot-cli' has been removed because GitHub has replaced it with 'gh-copilot'."; # Added 2025-06-01
+  gitversion = throw "'gitversion' has been removed because it produced a broken build and was unmaintained"; # Added 2025-08-30
   givaro_3 = throw "'givaro_3' has been removed as it is end-of-life. Consider using the up-to-date 'givaro' instead"; # Added 2025-05-07
   givaro_3_7 = throw "'givaro_3_7' has been removed as it is end-of-life. Consider using the up-to-date 'givaro' instead"; # Added 2025-05-07
   gkraken = throw "'gkraken' has been deprecated by upstream. Consider using the replacement 'coolercontrol' instead."; # Added 2024-11-22
