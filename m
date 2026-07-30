From: "Lio Lunesu" <lio.lunesu@defang.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/amazon-image: retry fetch-ec2-metadata on failure
Date: Thu, 30 Jul 2026 09:37:50 +0000
Message-ID: <547362.patch.39673e4229ef@nixpkgs.nixlore.dev>
In-Reply-To: <547362@nixpkgs.nixlore.dev>
References: <547362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362/commits/39673e4229ef198caa955589ceebe704e9c6963b
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetcher now exits non-zero when IMDS is unreachable or rejects the
token it issued, but exiting is only half the story: the instance still
boots without its user data. IMDS being slow or briefly unauthenticated
at first boot is exactly the transient case worth retrying, so restart
the unit on failure.

RestartSec=10 with StartLimitIntervalSec=300 and StartLimitBurst=5 gives
five attempts spread over five minutes. Bounding it matters: a run takes
upwards of ten seconds, so under the default ten-second start limit
window the rate limit would never trip and an instance with no metadata
service at all would restart forever instead of settling into a visible
failure.

Assisted-by: Claude Code (claude-opus-5)
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01Sxoeoon2SQcbxnaG9tExNY
---
 nixos/modules/virtualisation/amazon-image.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index a66687e3b36e..4a21b4814b04 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -108,6 +108,15 @@ in
       script = builtins.readFile ./ec2-metadata-fetcher.sh;
       serviceConfig.Type = "oneshot";
       serviceConfig.StandardOutput = "journal+console";
+      # The fetcher now exits non-zero when IMDS is unreachable or rejects our
+      # token. That is frequently transient at first boot, and an instance that
+      # loses this race never gets its user data, so retry a bounded number of
+      # times before giving up and staying failed.
+      serviceConfig.RemainAfterExit = true;
+      serviceConfig.Restart = "on-failure";
+      serviceConfig.RestartSec = 10;
+      startLimitIntervalSec = 300;
+      startLimitBurst = 5;
     };
 
     # Amazon-issued AMIs include the SSM Agent by default, so we do the same.
