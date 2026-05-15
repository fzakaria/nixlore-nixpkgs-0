From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: skip tests failing on Darwin
Date: Fri, 15 May 2026 16:57:33 +0000
Message-ID: <520558.patch.50526230a493@nixpkgs.nixlore.dev>
In-Reply-To: <520558@nixpkgs.nixlore.dev>
References: <520558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520558/commits/50526230a493847b0eadfb2f32ac6e788aa1fbed
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index cf3f92cec8d6..edcfdcae34a4 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -518,6 +518,12 @@ let
               "test-tick-processor-arguments"
               "test-set-raw-mode-reset-signal"
             ]
+            # Apple SDK update broke something related to those tests, so skipping them for now
+            ++ lib.optionals (majorVersion == "24" && stdenv.hostPlatform.isDarwin) [
+              "test-worker-track-unmanaged-fds"
+              "test-esm-import-meta-main-eval"
+              "test-worker-debug"
+            ]
             # Those are annoyingly flaky, but not enough to be marked as such upstream.
             ++ lib.optional (majorVersion == "22") "test-child-process-stdout-flush-exit"
             ++ lib.optional (
