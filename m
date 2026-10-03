From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/guix: add `~/.config` as a fallback if XDG_CONFIG_HOME is unset
Date: Sat, 03 Oct 2026 15:55:07 +0000
Message-ID: <569880.patch.e859e0d7e139@nixpkgs.nixlore.dev>
In-Reply-To: <569880@nixpkgs.nixlore.dev>
References: <569880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569880/commits/e859e0d7e13988b6adfdd1317b5c81c89cb4bff9
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise only `/guix/current/bin` gets added to PATH

before:
    export PATH="${XDG_CONFIG_HOME}/guix/current/bin:$HOME/.guix-home/profile/bin:$HOME/.guix-profile/bin: ...
    # empty string if unset

after:
    export PATH="${XDG_CONFIG_HOME:-$HOME/.config}/guix/current/bin:$HOME/.guix-home/profile/bin:$HOME/.guix-profile/bin: ...
    # has ~/.config as fallback
---
 nixos/modules/services/misc/guix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 28b4f7fd54bd..cc72b8323187 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -35,7 +35,7 @@ let
     # The default Guix profile managed by `guix pull`. Take note this should be
     # the profile with the most precedence in `PATH` env to let users use their
     # updated versions of `guix` CLI.
-    "current-guix" = "\${XDG_CONFIG_HOME}/guix/current";
+    "current-guix" = "\${XDG_CONFIG_HOME:-$HOME/.config}/guix/current";
 
     # The default Guix home profile. This profile contains more than exports
     # such as an activation script at `$GUIX_HOME_PROFILE/activate`.
