From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchgit.dumb-http-signed-tag: restore dumb protocol testing
Date: Thu, 26 Nov 2026 09:44:01 +0000
Message-ID: <593518.patch.44319ba924be@nixpkgs.nixlore.dev>
In-Reply-To: <593518@nixpkgs.nixlore.dev>
References: <593518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593518/commits/44319ba924be9fc1b0f128457866c6eef48e9e4a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The remote repository used for testing fetchgit using Git's "dumb" HTTP
protocol supports the "smart" protocol.  Git's default behaviour is to
use the "smart" protocol where available, which means this test isn't
testing the behaviour it purports to test.

Add a preFetch hook to set the `GIT_SMART_HTTP` environment variable.
This prevents using the "smart" protocol, so this test once again checks
that fetchgit works with the "dumb" protocol.

Also add a detailed comment explaining (a) why we can't use GitHub for
this test, and (b) what would be necessary to test automatic fallback to
the "dumb" protocol.

Closes #426056.
---
 pkgs/build-support/fetchgit/tests.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 25bb55ed53bf..3079b7e2d671 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -129,10 +129,32 @@
     fetchSubmodules = true;
   };
 
+  # 26 November 2026: GitHub only supports the "smart" Git HTTP protocol, so
+  # isn't a suitable target for this test[0].  Further, I (@me-and) haven't
+  # been able to find any server that *only* supports the "dumb" protocol,
+  # which means testing the "dumb" protocol still works requires setting
+  # environment variables to prevent the "smart" protocol being used.  That
+  # means we're still testing that the "dumb" protocol works, but we're not
+  # testing automatic fallback to the "dumb" protocol for servers that don't
+  # support the "smart" protocol.
+  #
+  # [0]: https://github.blog/news-insights/the-library/git-dumb-http-transport-to-be-turned-off-in-90-days/
+  #
+  # To test automatic fallback, I believe we'd need to do one of the following:
+  #
+  # - Find a server that's both sufficiently reliable to be used for Nixpkgs
+  #   tests, and that doesn't support the "smart" protocol at all.  In this
+  #   circumstance, I expect we'd also want to add a check that the server
+  #   doesn't get updated to add "smart" support in future, so we make sure the
+  #   test doesn't silently switch to using the "smart" protocol after all.
+  # - Swap this test for one that spins up a pair of VMs or containers.  One
+  #   would run a Git server that is configured to only support the "dumb"
+  #   protocol, and the other would perform the fetchgit operation.
   dumb-http-signed-tag = testers.invalidateFetcherByDrvHash fetchgit {
     name = "dumb-http-signed-tag-source";
     url = "https://git.scottworley.com/pub/git/pinch";
     rev = "v3.0.14";
+    preFetch = "export GIT_SMART_HTTP=0";
     sha256 = "sha256-bd0Lx75Gd1pcBJtwz5WGki7XoYSpqhinCT3a77wpY2c=";
   };
 
