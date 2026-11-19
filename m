From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ec2-metadata-fetcher: bound the IMDS fetch
Date: Thu, 19 Nov 2026 23:39:19 +0000
Message-ID: <590664.patch.43f1cad027db@nixpkgs.nixlore.dev>
In-Reply-To: <590664@nixpkgs.nixlore.dev>
References: <590664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590664/commits/43f1cad027dbf5fa44ae5c80243ff231cbc0d67e
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With IMDS disabled or blocked, each metadata request waited for the
kernel's TCP connect timeout, and instances took about 7 minutes to
reach multi-user.target.

Assisted-by: Claude:claude-opus-5-5
---
 .../virtualisation/ec2-metadata-fetcher.sh    | 44 +++++++++++++------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index b62839871318..6802828dd693 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -7,18 +7,32 @@ IMDS_ENDPOINTS="http://169.254.169.254 http://[fd00:ec2::254]"
 IMDS_BASE_URL="http://169.254.169.254"
 IMDS_TOKEN=""
 
+# IMDS can take a moment to answer after launch, so keep retrying, but give up
+# after 30 seconds so that instances with IMDS disabled or blocked boot quickly.
+deadline=$((SECONDS + 30))
+
+imds_curl_flags=(--silent --show-error --fail --connect-timeout 1 --max-time 5)
+
+imds_curl() {
+  curl "${imds_curl_flags[@]}" "$@"
+}
+
+# Also cuts curl's own retries short at the deadline.
+imds_curl_until_deadline() {
+  local left=$((deadline - SECONDS))
+  # 28 is curl's exit code for timeouts
+  [ "$left" -gt 0 ] || return 28
+  timeout "$left" curl "${imds_curl_flags[@]}" "$@"
+}
+
 get_imds_token() {
   local endpoint=$1
   # retry-delay of 1 selected to give the system a second to get going,
   # but not add a lot to the bootup time
-  curl \
-    --silent \
-    --show-error \
+  imds_curl_until_deadline \
     --retry 3 \
     --retry-delay 1 \
-    --fail \
     -X PUT \
-    --connect-timeout 1 \
     -H "X-aws-ec2-metadata-token-ttl-seconds: 600" \
     "$endpoint/latest/api/token"
 }
@@ -27,20 +41,16 @@ preflight_imds_token() {
   local endpoint=$1
   # retry-delay of 1 selected to give the system a second to get going,
   # but not add a lot to the bootup time
-  curl \
-    --silent \
-    --show-error \
+  imds_curl_until_deadline \
     --retry 3 \
     --retry-delay 1 \
-    --fail \
-    --connect-timeout 1 \
     -H "X-aws-ec2-metadata-token: $IMDS_TOKEN" \
     -o /dev/null \
     "$endpoint/1.0/meta-data/instance-id"
 }
 
 try=1
-while [ $try -le 3 ]; do
+while [ $try -le 3 ] && [ $SECONDS -lt $deadline ]; do
   echo "(attempt $try/3) getting an EC2 instance metadata service v2 token..."
   for endpoint in $IMDS_ENDPOINTS; do
     IMDS_TOKEN=$(get_imds_token "$endpoint") && IMDS_BASE_URL=$endpoint && break
@@ -56,20 +66,26 @@ if [ "$IMDS_TOKEN" == "" ]; then
   echo "failed to fetch an IMDSv2 token."
 fi
 
+reachable=""
 try=1
-while [ $try -le 10 ]; do
+while [ $try -le 10 ] && [ $SECONDS -lt $deadline ]; do
   echo "(attempt $try/10) validating the EC2 instance metadata service v2 token..."
-  preflight_imds_token "$IMDS_BASE_URL" && break
+  preflight_imds_token "$IMDS_BASE_URL" && reachable=1 && break
   try=$((try + 1))
   sleep 1
 done
 
+if [ -z "$reachable" ]; then
+  echo "the EC2 instance metadata service is unreachable, not fetching instance metadata."
+  exit 1
+fi
+
 echo "getting EC2 instance metadata..."
 
 get_imds() {
   # --fail to avoid populating missing files with 404 HTML response body
   # || true to allow the script to continue even when encountering a 404
-  curl --silent --show-error --fail --header "X-aws-ec2-metadata-token: $IMDS_TOKEN" "$@" || true
+  imds_curl --header "X-aws-ec2-metadata-token: $IMDS_TOKEN" "$@" || true
 }
 
 try_decompress() {
