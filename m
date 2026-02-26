From: "Roman Stein" <roman.stein@st2n.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rspamd: Add extraArgs option to rspamd module
Date: Thu, 26 Feb 2026 15:45:10 +0000
Message-ID: <494414.patch.9e0d0461a56d@nixpkgs.nixlore.dev>
In-Reply-To: <494414@nixpkgs.nixlore.dev>
References: <494414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494414/commits/9e0d0461a56deae4f3fbd1ac33dd838b12851b16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add extraArgs option to pass additional command-line arguments to rspamd, allowing variables to be defined for use in UCL configuration files.

(cherry picked from commit 39105a7501f7408ae73082af9bcd496c566f2aab)
---
 nixos/modules/services/mail/rspamd.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 715376e24f88..189d2c078e0d 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -383,6 +383,18 @@ in
         '';
       };
 
+      extraArgs = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [
+          "--var=RBL_API_KEY=\${RBL_API_KEY}"
+        ];
+        description = ''
+          A list of extra command line arguments to pass to rspamd.
+          Check `rspamd --help` for possible arguments.
+        '';
+      };
+
       user = mkOption {
         type = types.str;
         default = "rspamd";
@@ -478,7 +490,7 @@ in
       restartTriggers = [ rspamdDir ];
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/rspamd ${optionalString cfg.debug "-d"} -c /etc/rspamd/rspamd.conf -f";
+        ExecStart = "${cfg.package}/bin/rspamd ${optionalString cfg.debug "-d"} ${escapeShellArgs cfg.extraArgs} -c /etc/rspamd/rspamd.conf -f";
         Restart = "always";
 
         User = "${cfg.user}";
