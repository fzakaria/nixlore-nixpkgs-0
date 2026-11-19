From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.systems: warn on usage of mingw aliases
Date: Thu, 19 Nov 2026 15:37:24 +0000
Message-ID: <590502.patch.cada43449058@nixpkgs.nixlore.dev>
In-Reply-To: <590502@nixpkgs.nixlore.dev>
References: <590502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590502/commits/cada434490581f630957b2ae00b53ece4b1b9982
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |  2 ++
 lib/systems/examples.nix             | 10 +++++-----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 23571f5fa9a8..84259926f6be 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -533,6 +533,8 @@
 
 - Added the `prometheus-podman-exporter` package and an accompanying `prometheus.exporters.podman` service.
 
+- `pkgsCross.mingw32`, `pkgsCross.mingwW64`, `pkgsCross.ucrt64` & `pkgsCross.ucrtAarch64` aliases now warn about deprecation in the next release.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 88207cb845c1..1e6b56c90211 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -368,11 +368,11 @@ rec {
   };
 
   # mingw-64 back compat
-  # TODO: Warn after 26.05, and remove after 26.11.
-  mingw32 = mingw-msvcrt-i686;
-  mingwW64 = mingw-msvcrt-x86_64;
-  ucrt64 = mingw-ucrt-x86_64;
-  ucrtAarch64 = mingw-ucrt-aarch64;
+  # TODO(27.05): remove
+  mingw32 = lib.warnOnInstantiate "mingw32 has been replaced by mingw-msvcrt-i686" mingw-msvcrt-i686;
+  mingwW64 = lib.warnOnInstantiate "mingwW64 has been replaced by mingw-msvcrt-x86_64" mingw-msvcrt-x86_64;
+  ucrt64 = lib.warnOnInstantiate "ucrt64 has been replaced by mingw-ucrt-x86_64" mingw-ucrt-x86_64;
+  ucrtAarch64 = lib.warnOnInstantiate "ucrtAarch64 has been replaced by mingw-ucrt-aarch64" mingw-ucrt-aarch64;
 
   # Target the MSVC ABI
   x86_64-windows = {
