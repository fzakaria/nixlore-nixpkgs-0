From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcld: 0.41.0 -> 0.55.0
Date: Tue, 28 Apr 2026 05:43:42 +0000
Message-ID: <514318.patch.13cd7008d966@nixpkgs.nixlore.dev>
In-Reply-To: <514318@nixpkgs.nixlore.dev>
References: <514318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514318/commits/13cd7008d96673f8a4d866ff5f346c75352c84f7
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcld/compgen.patch | 11 ++++-------
 pkgs/by-name/tc/tcld/package.nix   |  4 ++--
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tc/tcld/compgen.patch b/pkgs/by-name/tc/tcld/compgen.patch
index 5c9c615dac12..5f7bd678282e 100644
--- a/pkgs/by-name/tc/tcld/compgen.patch
+++ b/pkgs/by-name/tc/tcld/compgen.patch
@@ -1,15 +1,12 @@
 diff --git a/app/app.go b/app/app.go
-index 57a9b36fdb..96acf94dc1 100644
+index a9c2dae..23d1527 100644
 --- a/app/app.go
 +++ b/app/app.go
-@@ -28,6 +28,7 @@
+@@ -38,6 +38,7 @@ func NewApp(params AppParams) (*cli.App, error) {
  			EnableDebugLogsFlag,
  		},
- 		Commands: params.Commands,
+ 		Commands: enabledCommands,
 +		EnableBashCompletion: true,
  	}
  
- 	return app, nil
-diff --git a/compgen.patch b/compgen.patch
-new file mode 100644
-index 0000000000..e69de29bb2
+ 	return app, nil
\ No newline at end of file
diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
index 3a7158460014..79591cfc452d 100644
--- a/pkgs/by-name/tc/tcld/package.nix
+++ b/pkgs/by-name/tc/tcld/package.nix
@@ -10,12 +10,12 @@
 
 buildGoModule (finalAttrs: {
   pname = "tcld";
-  version = "0.41.0";
+  version = "0.55.0";
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "tcld";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jnm6l9Jj1mi9esDS6teKTEMhq7V1QD/dTl3qFhKsW4o=";
+    hash = "sha256-VbhjfcGSXMJr/oaSDA7s8EuJhmyCdFfyix4T0bTfNE0=";
     # Populate values from the git repository; by doing this in 'postFetch' we
     # can delete '.git' afterwards and the 'src' should stay reproducible.
     leaveDotGit = true;
