From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphhopper: make the dependencies more stable to avoid constant hash changes
Date: Fri, 30 Oct 2026 16:52:16 +0000
Message-ID: <581051.patch.0185f14daeac@nixpkgs.nixlore.dev>
In-Reply-To: <581051@nixpkgs.nixlore.dev>
References: <581051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581051/commits/0185f14daeacf32a39ba2ef9e0145c3eaa002c92
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maven writes some metadata in the .m2 folder that changes a lot. To
avoid constant hash changes, we delete those metadata, not needed for
our build.
---
 pkgs/by-name/gr/graphhopper/package.nix  | 2 ++
 pkgs/by-name/gr/graphhopper/version.toml | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
index 1c7477f130e7..e647fe4248d7 100644
--- a/pkgs/by-name/gr/graphhopper/package.nix
+++ b/pkgs/by-name/gr/graphhopper/package.nix
@@ -55,6 +55,8 @@ let
         -o -name resolver-status.properties \
         -o -name _remote.repositories \) \
         -delete
+      # Also delete .meta files that can change between 2 invocations
+      rm $out/.m2/.meta -rf
     '';
 
     outputHashMode = "recursive";
diff --git a/pkgs/by-name/gr/graphhopper/version.toml b/pkgs/by-name/gr/graphhopper/version.toml
index c710f6c0f1b5..58349e921bf7 100644
--- a/pkgs/by-name/gr/graphhopper/version.toml
+++ b/pkgs/by-name/gr/graphhopper/version.toml
@@ -5,4 +5,4 @@ mapsBundle = "0.0.0-f171bcf55e447bf494348dd274cd377b73c951f6"
 [hash]
 src = "sha256-On4ovNr5MRRafpkhrpcKxRUgs5AwdtD5BD7AmC+iTj0="
 mapsBundle = "sha256-ehwWBIuYBwXu7W7uHYYuGl0lS4s6Tm5c4BfKPkY+w0A="
-mvnDeps = "sha256-dCqPqB6UTrJQyYJk/NvamD6sGK7sNeJ3FkGWxSKcBAk="
+mvnDeps = "sha256-UOxhOXb3ztdepTmBPOrMoeMZVCQTwpJS1cvIxAo/39E="
