From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] buildMozillaMach: fix Firefox 162 with SDK 26
Date: Wed, 09 Dec 2026 09:48:15 +0000
Message-ID: <599772.patch.e5f09c5f5285@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772/commits/e5f09c5f528595aeba91838ba2a3c089da6d1cdf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDK 26 lacks NSMenuItem.preferredImageVisibility. But calling it is only
necessary when Firefox is built with SDK 27, so it's safe to revert.

Not-cherry-picked-because: 26.11+ has apple-sdk_27 and uses it.
---
 pkgs/build-support/build-mozilla-mach/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index f8ae63a18dc1..a5b8616c4b31 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -401,6 +401,14 @@ buildStdenv.mkDerivation {
             ];
           })
         ]
+    ++ lib.optionals (lib.versionAtLeast version "162") [
+      # This patch uses SDK 27 API to fix a bug that is only present when built with SDK 27.
+      (fetchpatch {
+        url = "https://github.com/mozilla-firefox/firefox/commit/0ac748d4e5b7fa048f165f8abfcb2aefe2b099e8.patch";
+        hash = "sha256-c5ISr4UUYaYBjNKV98nxXPztpr+p7/HdE+8nVZqU8Kw=";
+        revert = true;
+      })
+    ]
     ++ extraPatches;
 
   postPatch = ''
