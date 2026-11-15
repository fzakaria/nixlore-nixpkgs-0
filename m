From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.shufflecake: install executable into `$bin/bin`
Date: Sun, 15 Nov 2026 10:02:59 +0000
Message-ID: <588530.patch.3dc834ee7a5f@nixpkgs.nixlore.dev>
In-Reply-To: <588530@nixpkgs.nixlore.dev>
References: <588530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588530/commits/3dc834ee7a5fade679725cef5452d517925c68e8
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executables must be placed under `bin` to be available in shell
environments (e.g., `environment.systemPackages`).
---
 doc/release-notes/rl-2611.section.md           | 2 ++
 pkgs/os-specific/linux/shufflecake/default.nix | 5 +++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0fcee2392c7d..6e3afdbe0c5e 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -382,6 +382,8 @@
   the outer to the inner function and were renamed to `enableAddonSigning` and
   `enableAddonSideload`, respectively.
 
+- `shufflecake`'s output directory structure was adjusted to match the convention (executables in `bin/`).
+
 - `fetchPnpmDeps`' `fetcherVersion = 1` and `fetcherVersion = 2` have been
   removed, as announced in the 26.05 release. Packages still using them now
   throw an evaluation error and must migrate to `fetcherVersion = 3` (or later)
diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index cf2649f0dd8f..27388d3e33a4 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -47,9 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
       $makeFlags \
       modules_install
 
-    install -Dm555 sflc/build/bin/sflc $bin/sflc
+    mkdir -p $bin/bin
+    install -Dm555 sflc/build/bin/sflc $bin/bin/sflc
     # v0.6 provides an alias for pre-v0.6 compatibility
-    ln -s sflc $bin/shufflecake
+    ln -s sflc $bin/bin/shufflecake
   '';
 
   meta = {
