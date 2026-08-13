From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libbacktrace: Unbreak cygwin build
Date: Thu, 13 Aug 2026 01:39:23 +0000
Message-ID: <552087.patch.199f517ed435@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087/commits/199f517ed4354086c937a6ceccfbae793439b1c8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See comment for details.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/li/libbacktrace/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
index 97f9b7f71fd6..2b1fffe8e1a0 100644
--- a/pkgs/by-name/li/libbacktrace/package.nix
+++ b/pkgs/by-name/li/libbacktrace/package.nix
@@ -77,6 +77,17 @@ stdenv.mkDerivation {
     (lib.enableFeature enableShared "shared")
   ];
 
+  # A (PE/COFF) DLL has to resolve every symbol at link time, and
+  # libtool declines to build one at all unless told unresolved symbols
+  # are not allowed. We don't have any unresolved symbols so we can pass
+  # this flag.
+  #
+  # We only want this affecting the build. It could mess up configure
+  # scripts if we defined it for the entire derivation.
+  #
+  # TODO use `lib.optionalString` at the cost of some rebuilds.
+  makeFlags = if enableShared && stdenv.hostPlatform.isPE then "LDFLAGS=-no-undefined" else null;
+
   doCheck = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl;
 
   passthru = {
