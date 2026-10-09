From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: skip test-dgram-connect-sync on darwin
Date: Fri, 09 Oct 2026 22:44:16 +0000
Message-ID: <572276.patch.c64902d60258@nixpkgs.nixlore.dev>
In-Reply-To: <572276@nixpkgs.nixlore.dev>
References: <572276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572276/commits/c64902d60258ce9c068984ecf3bb5a8edce8db43
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails with:
Error: connect EPERM 127.0.0.2:12345
---
 pkgs/development/web/nodejs/nodejs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index a39be261df71..57de20aef1dc 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -470,6 +470,11 @@ let
               "test-use-env-proxy-cli-http"
               "test-wasm-web-api"
             ]
+            # Darwin sandbox only allows 127.0.0.1 and ::1 for local
+            # networking, but this test connects to 127.0.0.2.
+            ++ lib.optional (
+              stdenv.buildPlatform.isDarwin && lib.versionAtLeast version "24"
+            ) "test-dgram-connect-sync"
             # Those are annoyingly flaky, but not enough to be marked as such upstream.
             ++ lib.optional (majorVersion == "22" && stdenv.hostPlatform.isRiscV64) "test-worker-messaging"
             ++ lib.optional (majorVersion == "26" && !stdenv.buildPlatform.isDarwin) "test-net-boundsocket"
