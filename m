From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gclient2nix: name each dep after its checkout path
Date: Thu, 27 Aug 2026 01:04:16 +0000
Message-ID: <556878.patch.81787bced027@nixpkgs.nixlore.dev>
In-Reply-To: <556878@nixpkgs.nixlore.dev>
References: <556878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556878/commits/81787bced0272410385821c464af1b82907cc5dc
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every gclient dep was fetched without a `name`, so all of them ended up
as `source` in build output and store paths. Use the checkout path
instead, e.g. `src-third_party-angle`.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/by-name/gc/gclient2nix/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gclient2nix/package.nix b/pkgs/by-name/gc/gclient2nix/package.nix
index 32ce999f8f55..8c9bd11c1250 100644
--- a/pkgs/by-name/gc/gclient2nix/package.nix
+++ b/pkgs/by-name/gc/gclient2nix/package.nix
@@ -21,8 +21,11 @@ let
     depsAttrsOrFile:
     let
       depsAttrs = if lib.isAttrs depsAttrsOrFile then depsAttrsOrFile else lib.importJSON depsAttrsOrFile;
-      fetchdep = dep: fetchers.${dep.fetcher} dep.args;
-      fetchedDeps = lib.mapAttrs (_name: fetchdep) depsAttrs;
+      # Name each source after its gclient checkout path, instead of the default "source".
+      fetchdep =
+        path: dep:
+        fetchers.${dep.fetcher} ({ name = lib.strings.sanitizeDerivationName path; } // dep.args);
+      fetchedDeps = lib.mapAttrs fetchdep depsAttrs;
       manifestContents = lib.mapAttrs (_: dep: {
         path = dep;
       }) fetchedDeps;
