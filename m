From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Revert "ly: Add session_log path to ly default config (#472717)"
Date: Sun, 14 Dec 2025 03:01:40 +0000
Message-ID: <470595.patch.d17149a02034@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/d17149a0203488c5fa0bd9c02a7932d4d94518ed
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 678f9ce5b7a5e126a6c63d23d661988c77fef95b, reversing
changes made to 87cc2ba49137c70f8f3d8450c9eed36d4b08744e.

Ly currently can't gracefully handle the missing parent directory of the
log file. In the commit to be reverted, the session log path is set to
`~/.local/state/ly-session.log`. If `~/.local/state` doesn't exist,
which is common when a new user is created with an empty home directory,
Ly can't automatically create the parent directory for the log file,
instead it prints a rather vague `FileNotFound` error message,
potentially confusing nost users.

See also the issue in the upstream repository:
<https://codeberg.org/fairyglade/ly/issues/896>.
---
 nixos/modules/services/display-managers/ly.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 87cb986f93d3..d9505c440a43 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -45,7 +45,6 @@ let
     xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xorg.xauth}/bin/xauth";
     x_cmd = lib.optionalString xcfg.enable xserverWrapper;
     setup_cmd = dmcfg.sessionData.wrapper;
-    session_log = ".local/state/ly-session.log";
   };
 
   finalConfig = defaultConfig // cfg.settings;
