From: "Steven Conaway" <steven.conaway@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] koreader: regenerate thirdparty sources in updateScript
Date: Sat, 24 Oct 2026 04:34:33 +0000
Message-ID: <578165.patch.ea16e85f2a96@nixpkgs.nixlore.dev>
In-Reply-To: <578165@nixpkgs.nixlore.dev>
References: <578165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578165/commits/ea16e85f2a963f9136889f28375ea5c09f57458f
X-GitHub-Login: SConaway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

koreader-base's thirdparty pins can change on every release, so
re-derive thirdparty-sources.nix from the newly fetched source tree
after a version bump.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ko/koreader/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix
index 2ef922387615..182131c707f5 100644
--- a/pkgs/by-name/ko/koreader/package.nix
+++ b/pkgs/by-name/ko/koreader/package.nix
@@ -479,7 +479,7 @@ stdenv.mkDerivation {
     inherit src_repo luajit_koreader;
     updateScript = writeScript "update-koreader" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p nix curl jq nix-update common-updater-scripts
+      #!nix-shell -i bash -p nix curl jq nix-update common-updater-scripts nix-prefetch-git git python3
       set -eou pipefail
       version=$(nix eval --raw --file . koreader.version)
       nix-update koreader
@@ -493,6 +493,15 @@ stdenv.mkDerivation {
         hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . koreader.src.url --system "$system")))
         update-source-version koreader $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
       done
+      # koreader-base's own thirdparty deps (versions, patches, which ones even
+      # exist) can and do change on every release -- re-derive our pins from the
+      # newly-fetched source tree rather than let them silently go stale. See
+      # update-thirdparty-sources.py for what this can't fully automate on its
+      # own (needs a human to read its stderr warnings and, occasionally, this
+      # package's own postPatch).
+      koreaderSrc=$(nix eval --raw -f . koreader.src_repo)
+      python3 pkgs/by-name/ko/koreader/update-thirdparty-sources.py \
+        "$koreaderSrc" pkgs/by-name/ko/koreader/thirdparty-sources.nix
     '';
   };
 
