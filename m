From: "Alexander Bantyev" <balsoft@balsoft.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/eval/compare: use attributePositionInformation
Date: Wed, 20 May 2026 14:41:37 +0000
Message-ID: <522257.patch.bef416a1b6ae@nixpkgs.nixlore.dev>
In-Reply-To: <522257@nixpkgs.nixlore.dev>
References: <522257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522257/commits/bef416a1b6ae4d1b64bf76c5c6d252a712eb6a66
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the new attributePositionInformation instead of
meta.maintainersPosition and meta.teamsPosition.
---
 ci/eval/compare/maintainers.nix         | 13 ++++++++-----
 ci/eval/compare/test.nix                |  2 +-
 pkgs/stdenv/generic/check-meta.nix      |  1 +
 pkgs/stdenv/generic/make-derivation.nix |  2 +-
 4 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index a471aa769ff2..f648c92691fd 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -54,12 +54,15 @@ let
     drv:
     (lib.unique (
       map (pos: lib.removePrefix nixpkgsRoot pos.file) (
+        let
+          info = drv.attributePositionInformation;
+        in
         lib.filter (x: x != null) [
-          (drv.meta.maintainersPosition or null)
-          (drv.meta.teamsPosition or null)
-          (lib.unsafeGetAttrPos "src" drv)
-          (lib.unsafeGetAttrPos "pname" drv)
-          (lib.unsafeGetAttrPos "version" drv)
+          (info.meta.maintainers.__pos or null)
+          (info.meta.teams.__pos or null)
+          (info.src.__pos or null)
+          (info.pname.__pos or null)
+          (info.version.__pos or null)
         ]
         ++ lib.optionals (drv ? meta.position) [
           # Use ".meta.position" for cases when most of the package is
diff --git a/ci/eval/compare/test.nix b/ci/eval/compare/test.nix
index 1b4c6f15bede..705fc143692d 100644
--- a/ci/eval/compare/test.nix
+++ b/ci/eval/compare/test.nix
@@ -19,7 +19,7 @@ let
       (lib.imap0 (i: p: {
         path = p;
         update = _: {
-          meta.maintainersPosition.file = lib.concatStringsSep "/" p;
+          attributePositionInformation.meta.maintainers.__pos.file = lib.concatStringsSep "/" p;
           meta.nonTeamMaintainers = [ { githubId = i; } ];
           meta.teams =
             if githubTeams then [ { githubId = i + 100; } ] else [ { members = [ { githubId = i + 100; } ]; } ];
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 70c009c3e83a..a3542504e673 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -389,6 +389,7 @@ let
       isGutenprint = bool;
 
       # Used for the original location of the maintainer and team attributes to assist with pings.
+      # Deprecated, use `attributePositionInformation.meta.{maintainers,teams}.__pos`
       maintainersPosition = any;
       teamsPosition = any;
 
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 16444075f896..bbb78d3c0016 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -1073,7 +1073,7 @@ let
               mapAttrs (
                 name: value:
                 {
-                  __pos = builtins.unsafeGetAttrPos name a;
+                  __pos = unsafeGetAttrPos name a;
                 }
                 // optionalAttrs (isAttrs value) (value.attributePositionInformation or (process value))
               ) a;
