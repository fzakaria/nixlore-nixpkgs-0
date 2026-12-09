From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] buildMozillaMach: keep ESR 140 on SDK 15
Date: Wed, 09 Dec 2026 09:48:16 +0000
Message-ID: <599772.patch.5c016d313d55@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772/commits/5c016d313d55868186bc205232bf9c730e3ce2b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: reverts side effect of a backported patch.
---
 pkgs/build-support/build-mozilla-mach/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index a5b8616c4b31..cbe8609c7b9a 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -114,6 +114,7 @@ in
   pkgsBuildBuild,
 
   # Darwin
+  apple-sdk_15,
   apple-sdk_26,
   cups,
   rsync, # used when preparing .app directory
@@ -612,7 +613,7 @@ buildStdenv.mkDerivation {
     zip
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_26
+    (if lib.versionAtLeast version "145" then apple-sdk_26 else apple-sdk_15)
     cups
   ]
   ++ (lib.optionals (!stdenv.hostPlatform.isDarwin) (
