From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-tui: 0.6.0 -> 0.7.0
Date: Sun, 01 Mar 2026 19:04:54 +0000
Message-ID: <495583.patch.bdef5c4f65a2@nixpkgs.nixlore.dev>
In-Reply-To: <495583@nixpkgs.nixlore.dev>
References: <495583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495583/commits/bdef5c4f65a240409ae6d9861bb8dd3004251bd7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z39mP9rQAaGmERfUMPULfPUi473tY/tree/CHANGELOG.md
(cherry picked from commit c1c0d726a47ada248da48726a1d923f1e747f22e)
---
 pkgs/by-name/ra/radicle-tui/package.nix | 10 +++++-----
 pkgs/by-name/ra/radicle-tui/update.sh   |  5 +++--
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
index abce58f12e98..52e1a9502fc0 100644
--- a/pkgs/by-name/ra/radicle-tui/package.nix
+++ b/pkgs/by-name/ra/radicle-tui/package.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-tui";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.xyz";
     repo = "z39mP9rQAaGmERfUMPULfPUi473tY";
-    node = "z6MkswQE8gwZw924amKatxnNCXA55BMupMmRg7LvJuim2C1V";
-    tag = finalAttrs.version;
-    hash = "sha256-rz9l9GtycqZoROUI6Hn0Fv5Br0YCIrcHlEWLMP4hasQ=";
+    node = "z6MkgFq6z5fkF2hioLLSNu1zP2qEL1aHXHZzGH1FLFGAnBGz";
+    tag = "releases/${finalAttrs.version}";
+    hash = "sha256-2/pLlhilJyrZl9eLFWIh4YxlJwBbzjmb1Cg1xFSSl5k=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse HEAD > $out/.git_head
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-f9D4RKWw7y6z9rERuF7F6soyNITvKa6QVt34biZZ5JY=";
+  cargoHash = "sha256-U5Gt8o2OLiJwpDkSK+dNlIx7PtbcBbg61s9GpLG50Vg=";
 
   postPatch = ''
     substituteInPlace build.rs \
diff --git a/pkgs/by-name/ra/radicle-tui/update.sh b/pkgs/by-name/ra/radicle-tui/update.sh
index 36a50daf217f..8acbcf00aa85 100755
--- a/pkgs/by-name/ra/radicle-tui/update.sh
+++ b/pkgs/by-name/ra/radicle-tui/update.sh
@@ -8,8 +8,9 @@ dirname="$(dirname "${BASH_SOURCE[0]}")"
 url=$(nix-instantiate --eval --raw -A radicle-tui.src.url)
 old_node=$(nix-instantiate --eval --raw -A radicle-tui.src.node)
 
-ref=$(git ls-remote "$url" 'refs/namespaces/*/refs/tags/*' | cut -f2 | tail -1)
-[[ "$ref" =~ ^refs/namespaces/([^/]+)/refs/tags/([^/]+)$ ]]
+ref=$(git ls-remote "$url" 'refs/namespaces/*/refs/tags/releases/*' \
+  | cut -f2 | grep -Ev '\^\{\}$' | sort -t/ -k6rV | head -1)
+[[ "$ref" =~ ^refs/namespaces/([^/]+)/refs/tags/releases/([^/]+)$ ]]
 new_node="${BASH_REMATCH[1]}"
 version="${BASH_REMATCH[2]}"
 
