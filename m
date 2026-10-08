From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mole-cleaner: 1.46.0 -> 1.58.0
Date: Thu, 08 Oct 2026 00:24:02 +0000
Message-ID: <571553.patch.3db33796c371@nixpkgs.nixlore.dev>
In-Reply-To: <571553@nixpkgs.nixlore.dev>
References: <571553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571553/commits/3db33796c371e9356799d79595464184cc190e9e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tw93/Mole/releases/tag/V1.58.0
Diff: https://github.com/tw93/Mole/compare/V1.46.0...V1.58.0

Skip tests requiring access to `ps`.
---
 pkgs/by-name/mo/mole-cleaner/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
index bd5380f824d0..0096d857e595 100644
--- a/pkgs/by-name/mo/mole-cleaner/package.nix
+++ b/pkgs/by-name/mo/mole-cleaner/package.nix
@@ -33,16 +33,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "mole-cleaner";
-  version = "1.46.0";
+  version = "1.58.0";
 
   src = fetchFromGitHub {
     owner = "tw93";
     repo = "Mole";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-rIoVXEz4K0RFb1ir1gRCyDw5euNwQvLS0GwBsJhuApE=";
+    hash = "sha256-fk77PqWiRQu1q5c7VFpyS0HdfGhhfuPVOjPjmg2m+Xs=";
   };
 
-  vendorHash = "sha256-hLFlAy4AE1eNOxd4d75Mbo3ZKlwvNK7QV2DNVPd7NHc=";
+  vendorHash = "sha256-iGwtKV6mJfSgZ5rMB5ASXzdKTPBy9RqoysM4JRh0dts=";
 
   __structuredAttrs = true;
 
@@ -105,7 +105,11 @@ buildGoModule (finalAttrs: {
     export GOFLAGS="''${GOFLAGS//-trimpath/}"
     mkdir -p "$TMPDIR/mole-test-bin"
     ln -s ${duForTests} "$TMPDIR/mole-test-bin/du"
-    PATH="$TMPDIR/mole-test-bin:$PATH" go test ./...
+    # No usable ps in the build sandbox: /usr/bin is not mounted and nixpkgs'
+    # ps (adv_cmds) lacks entitlements, so %mem/rss are empty for foreign
+    # processes and exit 1. Upstream CI runs these against the system ps.
+    PATH="$TMPDIR/mole-test-bin:$PATH" go test \
+      -skip='AcceptsCurrentDarwinOutput|CollectProcessesUnderCommaLocale' ./...
     runHook postCheck
   '';
 
