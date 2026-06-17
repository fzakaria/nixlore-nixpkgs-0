From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] anytype: automatically update bun node_modules
Date: Wed, 17 Jun 2026 02:19:26 +0000
Message-ID: <532521.patch.5ea0b093bffb@nixpkgs.nixlore.dev>
In-Reply-To: <532521@nixpkgs.nixlore.dev>
References: <532521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532521/commits/5ea0b093bffbf7b8d46707bb03a3b507a93fb49a
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87450e1f172d539844f01a2f0b16296d7e7fab0e)
---
 pkgs/by-name/an/anytype/package.nix | 1 -
 pkgs/by-name/an/anytype/update.sh   | 3 ++-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index c51ad8832da4..5a5739564494 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -87,7 +87,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     dontFixup = true;
 
-    #TODO: update it in update script
     outputHash = "sha256-6IHFidjVDDzUOCRXVwjvzcLGKV6dWWS7k2jwrOuJ748=";
     outputHashMode = "recursive";
   };
diff --git a/pkgs/by-name/an/anytype/update.sh b/pkgs/by-name/an/anytype/update.sh
index de3617cb7223..c46478d044a4 100755
--- a/pkgs/by-name/an/anytype/update.sh
+++ b/pkgs/by-name/an/anytype/update.sh
@@ -57,5 +57,6 @@ tantivy_go_version=${tantivy_go_version//v}
 
 nix-update tantivy-go --version "$tantivy_go_version" --generate-lockfile
 nix-update anytype-heart --version "$middleware_version"
-update-source-version anytype --ignore-same-version --source-key=locales --rev="$locales_rev"
+update-source-version anytype --source-key=locales --rev="$locales_rev" --ignore-same-version
 nix-update anytype --version "$anytype_version"
+update-source-version anytype --source-key=node_modules --ignore-same-version --ignore-same-hash
