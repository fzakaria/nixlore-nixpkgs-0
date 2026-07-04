From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] spraycharles: drop msteams support
Date: Sat, 04 Jul 2026 22:50:42 +0000
Message-ID: <538525.patch.27204b5a4f55@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/27204b5a4f55ce5b48fa8da3f47ab8993b5414e7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spraycharles/drop-teams.patch | 61 +++++++++++++++++++
 pkgs/by-name/sp/spraycharles/package.nix      |  5 +-
 2 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sp/spraycharles/drop-teams.patch

diff --git a/pkgs/by-name/sp/spraycharles/drop-teams.patch b/pkgs/by-name/sp/spraycharles/drop-teams.patch
new file mode 100644
index 000000000000..2d876e005cf5
--- /dev/null
+++ b/pkgs/by-name/sp/spraycharles/drop-teams.patch
@@ -0,0 +1,61 @@
+diff --git a/spraycharles/lib/analyze.py b/spraycharles/lib/analyze.py
+index 537f6db..424f87e 100755
+--- a/spraycharles/lib/analyze.py
++++ b/spraycharles/lib/analyze.py
+@@ -4,7 +4,7 @@ from enum import Enum
+ from rich.table import Table
+ 
+ from spraycharles.lib.logger import console, logger
+-from spraycharles.lib.utils import discord, slack, teams, SMBStatus, SprayResult, HookSvc
++from spraycharles.lib.utils import discord, slack, SMBStatus, SprayResult, HookSvc
+ 
+ 
+ class Analyzer:
+@@ -210,8 +210,6 @@ class Analyzer:
+                     pass
+                 case HookSvc.SLACK:
+                     slack(self.webhook, self.host)
+-                case HookSvc.TEAMS:
+-                    teams(self.webhook, self.host)
+                 case HookSvc.DISCORD:
+                     discord(self.webhook, self.host)
+                 case _:
+diff --git a/spraycharles/lib/utils/__init__.py b/spraycharles/lib/utils/__init__.py
+index 59eda99..3615e4c 100644
+--- a/spraycharles/lib/utils/__init__.py
++++ b/spraycharles/lib/utils/__init__.py
+@@ -1,4 +1,4 @@
+-from spraycharles.lib.utils.notify import discord, teams, slack, HookSvc
++from spraycharles.lib.utils.notify import discord, slack, HookSvc
+ from spraycharles.lib.utils.ntlm_challenger import main as ntlm_challenger
+ from spraycharles.lib.utils.smbstatus import SMBStatus
+ from spraycharles.lib.utils.sprayresult import SprayResult
+diff --git a/spraycharles/lib/utils/notify.py b/spraycharles/lib/utils/notify.py
+index f39d10d..f0d62f9 100644
+--- a/spraycharles/lib/utils/notify.py
++++ b/spraycharles/lib/utils/notify.py
+@@ -1,12 +1,10 @@
+ from enum import Enum
+-import pymsteams
+ from discord_webhook import DiscordWebhook
+ import requests
+ 
+ 
+ class HookSvc(str, Enum):
+     SLACK   = "Slack"
+-    TEAMS   = "Teams"
+     DISCORD = "Discord"
+ 
+ 
+@@ -18,12 +16,6 @@ def slack(webhook, host):
+     response.raise_for_status()  # Raises an error for bad responses
+ 
+ 
+-def teams(webhook, host):
+-    notify = pymsteams.connectorcard(webhook)
+-    notify.text(f"Credentials guessed for host: {host}")
+-    notify.send()
+-
+-
+ def discord(webhook, host):
+     notify = DiscordWebhook(
diff --git a/pkgs/by-name/sp/spraycharles/package.nix b/pkgs/by-name/sp/spraycharles/package.nix
index c2619145884f..db30ac90c2d3 100644
--- a/pkgs/by-name/sp/spraycharles/package.nix
+++ b/pkgs/by-name/sp/spraycharles/package.nix
@@ -18,13 +18,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
+  # https://github.com/Tw1sm/spraycharles/pull/34
+  pythonRemoveDeps = [ "pymsteams" ];
+  patches = [ ./drop-teams.patch ];
+
   build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
     discord-webhook
     impacket
     numpy
-    pymsteams
     pyyaml
     requests
     requests-ntlm
