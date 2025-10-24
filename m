From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] nodejs: disable failing test on darwin
Date: Fri, 24 Oct 2025 11:00:35 +0000
Message-ID: <455195.patch.859dca22a1f9@nixpkgs.nixlore.dev>
In-Reply-To: <455195@nixpkgs.nixlore.dev>
References: <455195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455195/commits/859dca22a1f9a919b22e9abbf7614472d59ee8dc
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b97f76c701b695802bda50fc65fb9f04bf08c37c)
---
 pkgs/development/web/nodejs/nodejs.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 979a2d05630b..352362c1f651 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -428,6 +428,9 @@ let
 
               # Those are annoyingly flaky, but not enough to be marked as such upstream.
               "test-wasi"
+
+              # This is failing on newer macOS versions, no fix has yet been provided upstream:
+              "test-cluster-dgram-1"
             ]
             ++ lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [
               # These tests fail on x86_64-darwin (even without sandbox).
@@ -442,12 +445,9 @@ let
             ]
             # Those are annoyingly flaky, but not enough to be marked as such upstream.
             ++ lib.optional (majorVersion == "22") "test-child-process-stdout-flush-exit"
-            ++ lib.optionals (majorVersion == "22" && stdenv.buildPlatform.isDarwin) [
-              "test-cluster-dgram-1"
-              "test/sequential/test-http-server-request-timeouts-mixed.js"
-            ]
-            # This is failing on newer macOS versions, no fix has yet been provided upstream:
-            ++ lib.optional (majorVersion == "24" && stdenv.buildPlatform.isDarwin) "test-cluster-dgram-1"
+            ++ lib.optional (
+              majorVersion == "22" && stdenv.buildPlatform.isDarwin
+            ) "test/sequential/test-http-server-request-timeouts-mixed.js"
           )
         }"
       ];
