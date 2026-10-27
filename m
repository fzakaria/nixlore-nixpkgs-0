From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.16.6 -> 1.17.0
Date: Tue, 27 Oct 2026 23:36:09 +0000
Message-ID: <579850.patch.7d42479bc609@nixpkgs.nixlore.dev>
In-Reply-To: <579850@nixpkgs.nixlore.dev>
References: <579850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579850/commits/7d42479bc60915ccd37ae877d1abd0236e29e14a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/terraform/compare/v1.16.6...v1.17.0

Changelog: https://github.com/hashicorp/terraform/blob/v1.17.0/CHANGELOG.md
---
 pkgs/by-name/te/terraform/package.nix | 20 +++++++++----------
 pkgs/by-name/te/terraform/stty.patch  | 28 +++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/te/terraform/stty.patch

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index c6876e3689c8..92f5e95af80d 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -4,7 +4,6 @@
   buildGo127Module,
   fetchFromGitHub,
   makeWrapper,
-  coreutils,
   runCommand,
   runtimeShell,
   writeText,
@@ -15,18 +14,24 @@
 let
   package = buildGo127Module rec {
     pname = "terraform";
-    version = "1.16.6";
+    version = "1.17.0";
 
     src = fetchFromGitHub {
       owner = "hashicorp";
       repo = "terraform";
       rev = "v${version}";
-      hash = "sha256-FG9h7CcwX2ljiVql8BQPDzbjtHtjr764r7NuH7k+9pY=";
+      hash = "sha256-1TcZrcpIU14lnS0yD0kqJEKkp9M/1+c3+3jEPWP/Xdw=";
     };
 
-    vendorHash = "sha256-ZJ3Tfv1rjp0ijMjT1UD3tIW39v9IxckLW7EM/hjrI+4=";
+    proxyVendor = true; # darwin/linux hash mismatch
+    vendorHash = "sha256-0QVv6uLejijAjJJRMjvqvWXHVM2iIWOmhpf6IS79e+0=";
 
-    patches = [ ./provider-path-0_15.patch ];
+    patches = [
+      ./provider-path-0_15.patch
+      # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
+      # can't use substituteInPlace for the path in goModules when using proxyVendor so update dependency instead
+      ./stty.patch
+    ];
 
     # Set CGO_ENABLED based on platform:
     # - Linux: CGO_ENABLED=0 for static linking (avoids LTO plugin issues)
@@ -50,11 +55,6 @@ let
       substituteInPlace go.mod \
         --replace-quiet 'godebug tlskyber=0' 'godebug tlsmlkem=0'
     '';
-    postConfigure = ''
-      # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
-      substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
-        --replace-fail "/bin/stty" "${coreutils}/bin/stty"
-    '';
 
     nativeBuildInputs = [ installShellFiles ];
 
diff --git a/pkgs/by-name/te/terraform/stty.patch b/pkgs/by-name/te/terraform/stty.patch
new file mode 100644
index 000000000000..71fa2c7a3a7e
--- /dev/null
+++ b/pkgs/by-name/te/terraform/stty.patch
@@ -0,0 +1,28 @@
+diff --git a/go.mod b/go.mod
+index 4fe791e385..d388b9cef5 100644
+--- a/go.mod
++++ b/go.mod
+@@ -13,7 +13,7 @@ require (
+ 	github.com/apparentlymart/go-userdirs v0.0.0-20200915174352-b0c018a67c13
+ 	github.com/apparentlymart/go-versions v1.0.2
+ 	github.com/armon/circbuf v0.0.0-20190214190532-5111143e8da2
+-	github.com/bgentry/speakeasy v0.1.0
++	github.com/bgentry/speakeasy v0.2.0
+ 	github.com/bmatcuk/doublestar v1.1.5
+ 	github.com/chzyer/readline v0.0.0-20180603132655-2972be24d48e
+ 	github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc
+diff --git a/go.sum b/go.sum
+index ef11829654..fb26ed928f 100644
+--- a/go.sum
++++ b/go.sum
+@@ -165,8 +165,8 @@ github.com/beorn7/perks v1.0.1 h1:VlbKKnNfV8bJzeqoa4cOKqO6bYr3WgKZxO8Z16+hsOM=
+ github.com/beorn7/perks v1.0.1/go.mod h1:G2ZrVWU2WbWT9wwq4/hrbKbnv/1ERSJQ0ibhJ6rlkpw=
+ github.com/bgentry/go-netrc v0.0.0-20140422174119-9fd32a8b3d3d h1:xDfNPAt8lFiC1UJrqV3uuy861HCTo708pDMbjHHdCas=
+ github.com/bgentry/go-netrc v0.0.0-20140422174119-9fd32a8b3d3d/go.mod h1:6QX/PXZ00z/TKoufEY6K/a0k6AhaJrQKdFe6OfVXsa4=
+-github.com/bgentry/speakeasy v0.1.0 h1:ByYyxL9InA1OWqxJqqp2A5pYHUrCiAL6K3J+LKSsQkY=
+-github.com/bgentry/speakeasy v0.1.0/go.mod h1:+zsyZBPWlz7T6j88CTgSN5bM796AkVf0kBD4zp0CCIs=
++github.com/bgentry/speakeasy v0.2.0 h1:tgObeVOf8WAvtuAX6DhJ4xks4CFNwPDZiqzGqIHE51E=
++github.com/bgentry/speakeasy v0.2.0/go.mod h1:+zsyZBPWlz7T6j88CTgSN5bM796AkVf0kBD4zp0CCIs=
+ github.com/bmatcuk/doublestar v1.1.5 h1:2bNwBOmhyFEFcoB3tGvTD5xanq+4kyOZlB8wFYbMjkk=
+ github.com/bmatcuk/doublestar v1.1.5/go.mod h1:wiQtGV+rzVYxB7WIlirSN++5HPtPlXEo9MEoZQC/PmE=
+ github.com/bmatcuk/doublestar/v4 v4.10.0 h1:zU9WiOla1YA122oLM6i4EXvGW62DvKZVxIe6TYWexEs=
