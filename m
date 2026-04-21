From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] doc: release notes for iOS cross-compilation
Date: Tue, 21 Apr 2026 14:27:39 +0000
Message-ID: <512100.patch.867b73385cb0@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/867b73385cb0e141da5d706fb62beecc81db7d06
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index c4b51a37848b..a4bbbb7cb4d3 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -121,6 +121,8 @@
 
 - `writers.makeDataWriter` has been removed. It has been deprecated since 2023. Use `pkgs.writeTextFile` instead.
 
+- `darwin.xcode` now defaults to Xcode version 27.0.
+
 - `bosun` has been removed as it is no longer maintained upstream. the corresponding monitoring options has been removed.
 
 - `python3Packages.starlette-admin` v1.0.0 has released, which mainly refactors internals and adds a large set of new features. The high-level API is mostly unchanged, but users migrating from v0.17 may want to view [the migration guide](https://jowilf.github.io/starlette-admin/migration/#from-017x-to-100).
@@ -345,6 +347,12 @@
 
 - `navidromePlugins.apple-music` now uses a `bundleName` attribute which sets the plugin's name to match the plugin's documentation for easier use. You will need to update your Agent from `apple-music-plugin` to `apple-music` as noted in [their docs](https://github.com/navidrome/apple-music-plugin#installation).
 
+- iOS cross-compilation config targets `iphone64` and `iphone64-simulator` select Xcode with `darwin.xcode`. These targets default to the latest Xcode, currently `27.0`. iOS cross-compilation ignores `xcodeVer`. Override `darwin.xcode` explicitly to use an older Xcode SDK.
+
+- `lib.systems.examples.iphone64-simulator` now uses `aarch64-apple-ios-simulator` rather than `x86_64-apple-ios` to target Apple Silicon for simulator builds.
+
+- `lib.systems.examples.iphone64` and `lib.systems.examples.iphone64-simulator` cross-compilation targets now default to `useiOSPrebuilt = false`, using the Darwin cross-compilation toolchain with `apple-sdk`.
+
 ### Deprecations {#sec-nixpkgs-release-26.11-lib-deprecations}
 
 - Setting `config.allowBrokenPredicate` is deprecated in favor of
