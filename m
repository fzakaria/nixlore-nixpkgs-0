From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: document the prune-libtool-files setup hook
Date: Fri, 31 Jul 2026 08:01:48 +0000
Message-ID: <547671.patch.631263956ef4@nixpkgs.nixlore.dev>
In-Reply-To: <547671@nixpkgs.nixlore.dev>
References: <547671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547671/commits/631263956ef431f11305765cbefafd76cb563de3
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hook runs by default in every stdenv build and clears stale
dependency_libs paths from installed libtool .la files for shared libraries,
so later libtool commands do not use those paths.
Disable it with dontPruneLibtoolFiles.
---
 doc/stdenv/stdenv.chapter.md | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index d470f69d033d..7c6815c3d48f 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1480,6 +1480,16 @@ The check for reflexivity is direct and does not account for transitivity, so th
 
 This sets `SOURCE_DATE_EPOCH` to the modification time of the most recent file.
 
+### `prune-libtool-files.sh` {#prune-libtool-files.sh}
+
+This hook removes stale library dependency paths from libtool `.la` files for shared libraries.
+Shared libraries already record the libraries they need.
+`.la` files can also list dependencies in `dependency_libs`, but those paths can be incomplete or point to the wrong package output.
+For example, a path can point to a `dev` output with headers instead of the output that contains the library.
+The hook clears `dependency_libs` so later libtool commands do not use those stale paths.
+It runs during the fixup phase, the cleanup step after install, for every package by default.
+Set [`dontPruneLibtoolFiles`](#var-stdenv-dontPruneLibtoolFiles) to a non-empty value to disable it.
+
 ### `add-bin-to-path.sh` {#add-bin-to-path.sh}
 
 This setup hook checks if the `bin/` directory exists in the `$out` output path
