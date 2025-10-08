From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onetbb: Fix tests on !isx86 by setting HWLOC_SYNTHETIC
Date: Wed, 08 Oct 2025 22:15:26 +0000
Message-ID: <450089.patch.2834cb85802f@nixpkgs.nixlore.dev>
In-Reply-To: <450089@nixpkgs.nixlore.dev>
References: <450089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450089/commits/2834cb85802f5e6cc33eb95150cd3ea90793517a
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting core info fails on non-x86 because there's no /sys in the build
sandbox, which causes a few tests to fail.  Provide fake topology data
to satisfy those tests.
---
 pkgs/by-name/on/onetbb/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index 29e59fdb0512..ad181f1464ca 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -94,6 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = lib.optionalString (
       stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
     ) "--undefined-version";
+
+    # Some test fail because hwloc tries to read /sys on non-x86, which doesn't
+    # work in the build sandbox, so provide fake data to satisfy it
+    # See: https://www-lb.open-mpi.org/projects/hwloc/doc/v2.12.2/synthetic.html
+    HWLOC_SYNTHETIC = "node:1 core:1 pu:1";
   };
 
   meta = {
