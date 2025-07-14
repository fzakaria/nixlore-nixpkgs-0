From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.docutils: Fix upstream URL (repo.or.cz -> sourceforge)
Date: Mon, 14 Jul 2025 13:33:29 +0000
Message-ID: <425098.patch.de056b7fccc0@nixpkgs.nixlore.dev>
In-Reply-To: <425098@nixpkgs.nixlore.dev>
References: <425098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425098/commits/de056b7fccc0d207fb628feefb2f23c585aae849
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing frequent HTTP 503 Service Unavailable responses from
repo.or.cz, and I'm looking for an alternative upstream.

The project's ultimate upstream appears to be SourceForge: the project
homepage is hosted by SourceForge and the README references SourceForge
as the ultimate source of releases.

https://docutils.sourceforge.io/docs/dev/repository.html mentions the
Git mirror at repo.or.cz, but this appears to be more of a (read-only?)
convenience for project developers that prefer Git. There is also this
footnote:

  There are also 3rd-party mirrors and forks at GitHub, some of them
  orphaned. At the time of this writing (2021-11-03),
  https://github.com/live-clones/docutils/tree/master/docutils provides
  an hourly updated clone.

but this clone does not contain release tags.

Due to how this project is organized and the connectivity problems to
repo.or.cz, I suspect that the releases hosted on SourceForge are a
better upstream for nixpkgs, than to download corresponding releases
from the Git mirror at repo.or.cz.
---
 pkgs/development/python-modules/docutils/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index 2789c78eca25..3c33405c38b2 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromRepoOrCz,
+  fetchurl,
   buildPythonPackage,
   flit-core,
   pillow,
@@ -19,10 +19,9 @@ let
 
     disabled = pythonOlder "3.7";
 
-    src = fetchFromRepoOrCz {
-      repo = "docutils";
-      rev = "docutils-${version}";
-      hash = "sha256-Q+9yW+BYUEvPYV504368JsAoKKoaTZTeKh4tVeiNv5Y=";
+    src = fetchurl {
+      url = "mirror://sourceforge/docutils/docutils-${version}.tar.gz";
+      hash = "sha256-OmsYcy7fGC2qPNEndbuzOM9WkUaPke7rEJ3v9uv6mG8=";
     };
 
     build-system = [ flit-core ];
@@ -53,7 +52,7 @@ let
         psfl
         gpl3Plus
       ];
-      maintainers = with maintainers; [ ];
+      maintainers = with maintainers; [ jherland ];
     };
   };
 in
