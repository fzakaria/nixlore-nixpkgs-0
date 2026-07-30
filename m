From: "Lio Lunesu" <lio.lunesu@defang.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/ec2-metadata-fetcher: fail instead of fetching with a token IMDS rejects
Date: Thu, 30 Jul 2026 09:37:49 +0000
Message-ID: <547362.patch.da8e77655bc9@nixpkgs.nixlore.dev>
In-Reply-To: <547362@nixpkgs.nixlore.dev>
References: <547362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362/commits/da8e77655bc9776aabc714cf80ef537c7948d9b7
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If all 10 IMDSv2 token-validation attempts failed (e.g. persistent HTTP
401s during early boot), the script fell out of the validation loop,
fetched every metadata path anyway -- each one 401ing behind get_imds'
`|| true` -- wrote nothing, and exited 0. fetch-ec2-metadata.service
therefore reported success, /etc/ec2-metadata/user-data was never
created, and amazon-init silently skipped the instance's user data on
first boot while every unit looked green.

Two changes:

- The validation loop now acquires a fresh token before each retry. The
  reported 401s came after a token PUT that appeared to succeed, so the
  token we are holding is itself suspect; re-requesting it lets the
  transient case recover instead of retrying the same bad credential ten
  times. This is skipped when we never got a token at all, so the
  token-less (IMDSv1) path costs no extra requests.

- If validation never succeeds, exit non-zero rather than issuing
  requests we know will be rejected. The unit now fails visibly, which is
  also a behaviour change for machines running this profile without a
  reachable IMDS: fetch-ec2-metadata will be red there instead of quietly
  doing nothing. Nothing Requires= it, so boot is unaffected otherwise.

The IMDSv2 success path and the token-less path, where the preflight
succeeds without a token, are unchanged.

Fixes #542874

Assisted-by: Claude Code (claude-opus-5)
Claude-Session: https://claude.ai/code/session_01PsqGhkpjsb4kKAdVz25xKN
---
 .../virtualisation/ec2-metadata-fetcher.sh    | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index b62839871318..725cd1f6ba3e 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -57,13 +57,32 @@ if [ "$IMDS_TOKEN" == "" ]; then
 fi
 
 try=1
+imds_validated=""
 while [ $try -le 10 ]; do
   echo "(attempt $try/10) validating the EC2 instance metadata service v2 token..."
-  preflight_imds_token "$IMDS_BASE_URL" && break
+  if preflight_imds_token "$IMDS_BASE_URL"; then
+    imds_validated=1
+    break
+  fi
   try=$((try + 1))
   sleep 1
+  # The token we already hold can itself be the problem: IMDS may hand out a
+  # token that then only yields 401s. Get a fresh one before trying again.
+  # Skipped when we never obtained a token, since we are then validating the
+  # token-less (IMDSv1) path, which the loop above already gave up on.
+  if [ -n "$IMDS_TOKEN" ] && token=$(get_imds_token "$IMDS_BASE_URL"); then
+    IMDS_TOKEN="$token"
+  fi
 done
 
+if [ "$imds_validated" == "" ]; then
+  # Do not fall through to fetching metadata we know we cannot read: every
+  # request would fail, nothing would be written to $metaDir, and the unit
+  # would still report success, silently dropping the instance's user data.
+  echo "failed to access the EC2 instance metadata service at $IMDS_BASE_URL; giving up." >&2
+  exit 1
+fi
+
 echo "getting EC2 instance metadata..."
 
 get_imds() {
