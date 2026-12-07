From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dexter: 0.7.2 -> 0.8.1
Date: Mon, 07 Dec 2026 15:40:48 +0000
Message-ID: <598807.patch.996d3d253749@nixpkgs.nixlore.dev>
In-Reply-To: <598807@nixpkgs.nixlore.dev>
References: <598807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598807/commits/996d3d253749e518b5f5721a148a4e96a1a9d071
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/remoteoss/dexter/compare/v0.7.2...v0.8.1

Changelog: https://github.com/remoteoss/dexter/blob/refs/tags/v0.8.1/CHANGELOG.md
---
 pkgs/by-name/de/dexter/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/dexter/package.nix b/pkgs/by-name/de/dexter/package.nix
index 4a32e875895f..315989ec064a 100644
--- a/pkgs/by-name/de/dexter/package.nix
+++ b/pkgs/by-name/de/dexter/package.nix
@@ -3,31 +3,39 @@
   fetchFromGitHub,
   installShellFiles,
   lib,
+  sqlite,
   stdenv,
+  unixtools,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "dexter";
-  version = "0.7.2";
+  version = "0.8.1";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "remoteoss";
     repo = "dexter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4LAcV29ypn56UDt8RN+UdwR1ZMlGUixj+rwALo9a84g=";
+    hash = "sha256-gDW7CiHO/MHpKXVaXXWm8oecFYVQJjglaKYRhC4P7X4=";
   };
 
-  vendorHash = "sha256-1mJ4HdDCsZl/g8F+L+NrW2ACuiHe2aSheJO/1XfKAb4=";
+  vendorHash = "sha256-HETWmlMx0bUp33z398IgRKgdiDSmxxqY2LHyk06+IpA=";
   proxyVendor = true;
 
+  tags = [ "libsqlite3" ];
+
   ldflags = [
     "-s"
   ];
 
+  nativeCheckInputs = [ unixtools.ps ];
+
   nativeBuildInputs = [ installShellFiles ];
+  buildInputs = [ sqlite ];
 
   postInstall = ''
     mv $out/bin/cmd $out/bin/dexter
