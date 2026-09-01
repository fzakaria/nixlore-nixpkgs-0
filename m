From: "JostBrand" <brandstetterjost@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: explain in requireFile message why the mainline tarball fails
Date: Tue, 01 Sep 2026 17:37:42 +0000
Message-ID: <558864.patch.3661225f5574@nixpkgs.nixlore.dev>
In-Reply-To: <558864@nixpkgs.nixlore.dev>
References: <558864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558864/commits/3661225f5574aa171222486f8d42e308eaa45ab7
X-GitHub-Login: JostBrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users who follow the error message and download the current tarball from the
regular Workspace app for Linux page get the GCC 8-based mainline build.
That build is linked against libsoup 2 and bundles a legacy WebKitGTK 4.0
stack whose dependencies resolve against Nixpkgs' modern libraries, which
corrupts the heap of selfservice and AuthManagerDaemon ("free(): invalid
next size") and makes authentication fail with "The authentication service
could not be contacted".

Point users at the GCC 11 technical-preview tarball that this package
actually expects, and warn about the mainline tarball explicitly.
---
 pkgs/by-name/ci/citrix-workspace/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index 14a4860b6662..cfebbca5bc41 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -119,10 +119,16 @@ stdenv.mkDerivation (finalAttrs: {
 
     message = ''
       In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
-      the 64-bit binaries, .tar.gz from:
+      the x86_64 tarball (.tar.gz) of the "GCC 11" technical preview from:
 
       https://www.citrix.com/downloads/workspace-app/betas-and-tech-previews/workspace-app-tp-gcc11-for-linux.html
 
+      Note: the tarball offered on the regular "Workspace app for Linux" download page is
+      NOT compatible with this package. That mainline build is linked against libsoup 2 and
+      bundles a legacy WebKitGTK 4.0 stack which crashes on Nixpkgs (selfservice fails with
+      "The authentication service could not be contacted"). nixpkgs packages the GCC 11
+      technical-preview line (libsoup 3 / WebKitGTK 4.1) exclusively.
+
       (if you do not find version ${finalAttrs.version} there, try at
       https://www.citrix.com/downloads/workspace-app/)
 
