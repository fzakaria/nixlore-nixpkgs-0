From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: fix non-deterministic failing checks
Date: Tue, 10 Nov 2026 16:04:41 +0000
Message-ID: <586207.patch.e376bf3319e6@nixpkgs.nixlore.dev>
In-Reply-To: <586207@nixpkgs.nixlore.dev>
References: <586207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586207/commits/e376bf3319e6acb3156addeed7ea4db2850983ad
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behaviour of one of the tzdata checks depends on the current system
time, so is inherently non-deterministic.  Avoid that by overriding
"now" with the timestamp of the most recently updated file in the
sources.

Fixes #586169.
---
 pkgs/by-name/tz/tzdata/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 4b4675a81fd0..86a183120d46 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -98,6 +98,15 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   checkTarget = "check";
 
+  # The `now.ck` test depends on the current time, which is inherently
+  # non-deterministic.  Avoid that causing unexpected behaviour by overriding
+  # it with `SOURCE_DATE_EPOCH`, which is set as a default step in stdenv to
+  # the modification time of the most recent file in the unpacked sources, so
+  # we'll be testing as if "now" is the time the sources were released.
+  preCheck = ''
+    checkFlagsArray+=(CHECK_NOW_TIMESTAMP="$SOURCE_DATE_EPOCH")
+  '';
+
   installFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "zic=${buildPackages.tzdata.bin}/bin/zic"
   ];
