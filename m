From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/emacs: don't restartIfChanged
Date: Mon, 13 Jul 2026 00:07:08 +0000
Message-ID: <541252.patch.d92b5d2a16fd@nixpkgs.nixlore.dev>
In-Reply-To: <541252@nixpkgs.nixlore.dev>
References: <541252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541252/commits/d92b5d2a16fd0a811242f82615a68bcf8a8028a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/535449

This probably started happening with the rust rewrite of the switcher also
restarting user units now.

(cherry picked from commit 9ea8264500b87994378db382e93447bb9013aba1)
---
 nixos/modules/services/editors/emacs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 2cf753484a80..c47577a6ce09 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -80,6 +80,9 @@ in
       unitConfig = lib.optionalAttrs cfg.startWithGraphical {
         After = "graphical-session.target";
       };
+
+      # Long-lived session that ought to only be restarted manually
+      restartIfChanged = false;
     }
     // lib.optionalAttrs cfg.enable {
       wantedBy = if cfg.startWithGraphical then [ "graphical-session.target" ] else [ "default.target" ];
