From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcegit: 2025.25 -> 2025.29
Date: Mon, 04 Aug 2025 11:47:14 +0000
Message-ID: <430897.patch.085f714777da@nixpkgs.nixlore.dev>
In-Reply-To: <430897@nixpkgs.nixlore.dev>
References: <430897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430897/commits/085f714777daeaf7383db606dd8a8e97a953ddc7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/sourcegit/fix-darwin-git-path.patch      | 17 +++++++++++------
 pkgs/by-name/so/sourcegit/package.nix           |  4 ++--
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/so/sourcegit/fix-darwin-git-path.patch b/pkgs/by-name/so/sourcegit/fix-darwin-git-path.patch
index 14e5fb97ad07..f76faa9561ae 100644
--- a/pkgs/by-name/so/sourcegit/fix-darwin-git-path.patch
+++ b/pkgs/by-name/so/sourcegit/fix-darwin-git-path.patch
@@ -1,8 +1,8 @@
 diff --git a/src/Native/Linux.cs b/src/Native/Linux.cs
-index a24f1b6..4102274 100644
+index f6eb4eb..1840db7 100644
 --- a/src/Native/Linux.cs
 +++ b/src/Native/Linux.cs
-@@ -97,7 +97,7 @@ namespace SourceGit.Native
+@@ -119,7 +119,7 @@ namespace SourceGit.Native
              }
          }
  
@@ -10,21 +10,26 @@ index a24f1b6..4102274 100644
 +        public static string FindExecutable(string filename)
          {
              var pathVariable = Environment.GetEnvironmentVariable("PATH") ?? string.Empty;
-             var pathes = pathVariable.Split(Path.PathSeparator, StringSplitOptions.RemoveEmptyEntries);
+             var paths = pathVariable.Split(Path.PathSeparator, StringSplitOptions.RemoveEmptyEntries);
 diff --git a/src/Native/MacOS.cs b/src/Native/MacOS.cs
-index 5721fe8..bc2a57d 100644
+index a021a16..6b3dff0 100644
 --- a/src/Native/MacOS.cs
 +++ b/src/Native/MacOS.cs
-@@ -25,13 +25,7 @@ namespace SourceGit.Native
+@@ -46,18 +46,7 @@ namespace SourceGit.Native
  
          public string FindGitExecutable()
          {
 -            var gitPathVariants = new List<string>() {
--                 "/usr/bin/git", "/usr/local/bin/git", "/opt/homebrew/bin/git", "/opt/homebrew/opt/git/bin/git"
+-                "/usr/bin/git",
+-                "/usr/local/bin/git",
+-                "/opt/homebrew/bin/git",
+-                "/opt/homebrew/opt/git/bin/git"
 -            };
+-
 -            foreach (var path in gitPathVariants)
 -                if (File.Exists(path))
 -                    return path;
+-
 -            return string.Empty;
 +            return Linux.FindExecutable("git");
          }
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index d3d2b2906aeb..da8fa54dcf10 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -21,13 +21,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "sourcegit";
-  version = "2025.25";
+  version = "2025.29";
 
   src = fetchFromGitHub {
     owner = "sourcegit-scm";
     repo = "sourcegit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WPwvOfbCOCQBOvJU2HuGU9/Rh00MCmhZEaKn9Nr1Q0I=";
+    hash = "sha256-ptHiC5BaX0EP2uInGE7/FV61wsCU2V+FE1VHxJKN+70=";
   };
 
   patches = [ ./fix-darwin-git-path.patch ];
