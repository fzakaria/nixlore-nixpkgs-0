From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] doc/rl-2611: add Swift 6.2
Date: Sun, 30 Aug 2026 03:44:00 +0000
Message-ID: <557896.patch.3a5030e3569b@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/3a5030e3569b29ea63d33f78a39ee4639176f2b3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 5bfa21291139..41071dfbbf61 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -205,6 +205,16 @@
 - `nim-2_0` & `nim-2_2` and respective aliases have been removed; please migrate to `nim` or `nim-unwrapped` (nim 2.2.10).
 - `domoticz` has been updated from `2024.7` to `2026.x`, breaking third party applications and scripts using the old RType calls. Review the [release notes](https://github.com/domoticz/domoticz/blob/2026.2/History.txt#L398) for more information.
 
+- `swift` is no longer wrapped.
+  The `NIX_SWIFTFLAGS_COMPILE` variable is no longer supported.
+  If you need to pass custom flags to the Swift compiler, you must add them via your package’s build system.
+  The default target version used by `swiftc` on Darwin is the operating system major version.
+  This value may be overridden by the build system (e.g., SwiftPM defaults to 10.13 instead).
+  See the Swift documentation in Nixpkgs for details.
+
+- `swiftpm` is no longer wrapped to include Git to fetch dependencies.
+  Users with Git-based dependencies will need to add `git` to their dev shells or include it in their environment if they weren’t already.
+
 - `vimacs` has been removed, as it has not been maintained in 10 years and was built for an old version of vim (6.0).
 
 - The deprecated `appimageTools.extractType1`, `appimageTools.extractType2`, and `appimageTools.wrapType1` aliases now emit warnings. Use `appimageTools.extract` and `appimageTools.wrapType2` instead.
@@ -249,6 +259,9 @@
 
 - Firefox wrapper now accepts an optional `appDataDir` argument, which sets `MOZ_APP_DATA` to relocate Firefox application data. This is especially useful on macOS 27 and later, where wrapped Firefox applications may be denied access to profiles in traditional application data directory.
 
+- Swift has been upgraded to Swift 6.2.4 from Swift 5.10.1.
+  The Swift packaging has been rewritten.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
