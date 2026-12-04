From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] valkey: 9.1.3 -> 9.2.0
Date: Fri, 04 Dec 2026 11:44:48 +0000
Message-ID: <597473.patch.7631fa1e996d@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/7631fa1e996d678882c9ff107df57f2bfe02d043
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114448.f-WUTcbE_ZIm-3cwlmZ7q7H4orIxMSqSf-u-o47yzk8@z>

https://github.com/valkey-io/valkey/releases/tag/9.2.0

Includes the fix for CVE-2026-130822.

The test helpers call /bin/kill, which does not exist in the sandbox, so
write loads were never stopped. Call kill from PATH instead; the new
forkless full sync tests fail otherwise.

(cherry picked from commit 2286831dd8c66bbe7d87dc40980af691befd013f)
---
 pkgs/by-name/va/valkey/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 5421fa6f6fb9..af76100539cf 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "9.1.3";
+  version = "9.2.0";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-hRmxA/TV9P2OXMD515HlH5MFwQKZVVgNmmxyeDDXUJI=";
+    hash = "sha256-w64NFcv8n2+gdAOZpc6uWzbd2uoGcevD4ooXS3gh9oY=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
@@ -83,6 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace tests/support/server.tcl \
       --replace-fail 'exec /usr/bin/env' 'exec env'
 
+    # /bin/kill does not exist in the sandbox, so write loads were never stopped
+    substituteInPlace tests/support/util.tcl \
+      --replace-fail 'exec /bin/kill' 'exec kill'
+
     sed -i '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
       tests/support/util.tcl
 
