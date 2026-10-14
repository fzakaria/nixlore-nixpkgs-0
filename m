From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cups: define default policy fallbacks explicitly
Date: Wed, 14 Oct 2026 07:44:57 +0000
Message-ID: <573922.patch.8f1814f214df@nixpkgs.nixlore.dev>
In-Reply-To: <573922@nixpkgs.nixlore.dev>
References: <573922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573922/commits/8f1814f214df41100741286ab6cebceb32db30d0
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUPS fills in missing operation limits and privacy values at load time, logging nine warnings for the generated default policy. Spell out those exact fallbacks so the policy is complete without changing its effective access rules.

Assisted-by: OpenAI Codex (gpt-6-sol)
---
 nixos/modules/services/printing/cupsd.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 95488b33e8d3..7205fed9048a 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -509,12 +509,21 @@ in
       </Location>
 
       <Policy default>
-        <Limit Send-Document Send-URI Hold-Job Release-Job Restart-Job Purge-Jobs Set-Job-Attributes Create-Job-Subscription Renew-Subscription Cancel-Subscription Get-Notifications Reprocess-Job Cancel-Current-Job Suspend-Current-Job Resume-Job CUPS-Move-Job>
+        JobPrivateAccess default
+        JobPrivateValues default
+        SubscriptionPrivateAccess default
+        SubscriptionPrivateValues default
+
+        <Limit Validate-Job>
+          Order deny,allow
+        </Limit>
+
+        <Limit Send-Document Send-URI Hold-Job Release-Job Restart-Job Purge-Jobs Set-Job-Attributes Create-Job-Subscription Renew-Subscription Cancel-Subscription Get-Notifications Reprocess-Job Cancel-Current-Job Suspend-Current-Job Resume-Job Cancel-My-Jobs Close-Job CUPS-Move-Job CUPS-Get-Document>
           Require user @OWNER @SYSTEM
           Order deny,allow
         </Limit>
 
-        <Limit Pause-Printer Resume-Printer Set-Printer-Attributes Enable-Printer Disable-Printer Pause-Printer-After-Current-Job Hold-New-Jobs Release-Held-New-Jobs Deactivate-Printer Activate-Printer Restart-Printer Shutdown-Printer Startup-Printer Promote-Job Schedule-Job-After CUPS-Add-Printer CUPS-Delete-Printer CUPS-Add-Class CUPS-Delete-Class CUPS-Accept-Jobs CUPS-Reject-Jobs CUPS-Set-Default>
+        <Limit Pause-Printer Resume-Printer Set-Printer-Attributes Enable-Printer Disable-Printer Pause-Printer-After-Current-Job Hold-New-Jobs Release-Held-New-Jobs Deactivate-Printer Activate-Printer Restart-Printer Shutdown-Printer Startup-Printer Promote-Job Schedule-Job-After Cancel-Jobs CUPS-Add-Printer CUPS-Delete-Printer CUPS-Add-Class CUPS-Delete-Class CUPS-Accept-Jobs CUPS-Reject-Jobs CUPS-Set-Default>
           AuthType Basic
           Require user @SYSTEM
           Order deny,allow
