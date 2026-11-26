From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchFromGitHub.dumb-http-signed-tag: remove test
Date: Thu, 26 Nov 2026 09:05:52 +0000
Message-ID: <593505.patch.ec05ff715753@nixpkgs.nixlore.dev>
In-Reply-To: <593505@nixpkgs.nixlore.dev>
References: <593505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593505/commits/ec05ff715753bec15119cdf1ab6d7ab7aa0da297
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test seems to have been copied from the fetchgit tests, but doesn't
test any behaviour as GitHub doesn't support the "dumb HTTP" Git
protocol.
---
 pkgs/build-support/fetchgithub/tests.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/tests.nix b/pkgs/build-support/fetchgithub/tests.nix
index 05f87cdf7564..4f5d5c6e818d 100644
--- a/pkgs/build-support/fetchgithub/tests.nix
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -104,14 +104,6 @@
     fetchSubmodules = true;
   };
 
-  dumb-http-signed-tag = testers.invalidateFetcherByDrvHash fetchFromGitHub {
-    name = "dumb-http-signed-tag-source";
-    owner = "NixOS";
-    repo = "nix";
-    tag = "2.9.2";
-    sha256 = "sha256-uZCaBo9rdWRO/AlQMvVVjpAwzYijB2H5KKQqde6eHkg=";
-  };
-
   fetchTags = testers.invalidateFetcherByDrvHash fetchFromGitHub {
     name = "fetchFromGitHub-fetch-tags-test";
     owner = "NixOS";
