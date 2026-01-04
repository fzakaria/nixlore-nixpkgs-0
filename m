From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/virtualisation/ec2: fix preflight validation and variable scoping
Date: Sun, 04 Jan 2026 16:47:45 +0000
Message-ID: <476897.patch.b1444cab3c34@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897/commits/b1444cab3c34d726711512f1e7963d369dfda131
X-GitHub-Login: jrddunbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Preflight validation now validates against the endpoint that issued
  the token (IMDS_BASE_URL) instead of re-scanning all endpoints. The
  previous behavior could silently switch to a different endpoint and
  wasted time retrying unreachable ones.

- Add local keyword to endpoint variables in get_imds_token and
  preflight_imds_token to avoid polluting global scope.
---
 .../virtualisation/ec2-metadata-fetcher.sh       | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index 5b4cdb44386a..b62839871318 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -8,7 +8,7 @@ IMDS_BASE_URL="http://169.254.169.254"
 IMDS_TOKEN=""
 
 get_imds_token() {
-  endpoint=$1
+  local endpoint=$1
   # retry-delay of 1 selected to give the system a second to get going,
   # but not add a lot to the bootup time
   curl \
@@ -24,7 +24,7 @@ get_imds_token() {
 }
 
 preflight_imds_token() {
-  endpoint=$1
+  local endpoint=$1
   # retry-delay of 1 selected to give the system a second to get going,
   # but not add a lot to the bootup time
   curl \
@@ -59,17 +59,7 @@ fi
 try=1
 while [ $try -le 10 ]; do
   echo "(attempt $try/10) validating the EC2 instance metadata service v2 token..."
-  preflight_ok=""
-  for endpoint in $IMDS_ENDPOINTS; do
-    if preflight_imds_token "$endpoint"; then
-      IMDS_BASE_URL=$endpoint
-      preflight_ok=1
-      break
-    fi
-  done
-  if [ -n "$preflight_ok" ]; then
-    break
-  fi
+  preflight_imds_token "$IMDS_BASE_URL" && break
   try=$((try + 1))
   sleep 1
 done
