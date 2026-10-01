From: "Felix Becker" <felix+git@becker.koeln>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rspamd: drop redundant type attribute from worker blocks
Date: Thu, 01 Oct 2026 00:08:48 +0000
Message-ID: <568821.patch.16dbc2110bbb@nixpkgs.nixlore.dev>
In-Reply-To: <568821@nixpkgs.nixlore.dev>
References: <568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568821/commits/16dbc2110bbbe9839d8fb9d63c3934e6796679f3
X-GitHub-Login: devfbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module renders every worker as

  worker "<type>" {
    type = "<type>";
    ...
  }

rspamd takes the worker type from the block key (cfg_rcl.cxx,
rspamd_rcl_worker_handler: `const auto *worker_type = key;`), and
"type" is not in the handler's list of known worker attributes, so
every configured worker logs

  unknown worker attribute: type; worker type: <type>

at each start. The attribute has no effect; remove it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/mail/rspamd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 11867a6601ac..d1e891916c42 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -210,7 +210,6 @@ let
         in
         ''
           worker "${value.type}" {
-            type = "${value.type}";
             ${optionalString (value.enable != null) "enabled = ${lib.boolToYesNo (value.enable != false)};"}
             ${mkBindSockets value.enable value.bindSockets}
             ${optionalString (value.count != null) "count = ${toString value.count};"}
