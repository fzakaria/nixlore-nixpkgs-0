From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _1password-gui: updateScript.supportedFeatures = [ "commit" ]
Date: Fri, 04 Dec 2026 18:44:58 +0000
Message-ID: <597604.patch.ebfaacf68dc7@nixpkgs.nixlore.dev>
In-Reply-To: <597604@nixpkgs.nixlore.dev>
References: <597604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597604/commits/ebfaacf68dc78fb0e5b6396e064600b870bee43b
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the explicit "commit" supported feature declaration
`maintainers/scripts/update.py` will write its own commit message.

For cases where upstream only updates one OS, `update.sh`'s "($os only)"
appendage to `newVersion` was ignored.

This was missed since the beginning, neither I nor my reviewers caught
it.

But to our _defense_ this wasn't a particularly easy to find feature.

```
% git worktree add .backyonder 049594d9c417
Preparing worktree (detached HEAD 049594d9c417)
Updating files: 100% (48849/48849), done.
HEAD is now at 049594d9c417 _1password-gui: update.sh improvements
% rg -Flt nix 'supportedFeatures = [ "commit" ]' .backyonder | wc -l
12
```
---
 pkgs/by-name/_1/_1password-gui/darwin.nix | 5 ++++-
 pkgs/by-name/_1/_1password-gui/linux.nix  | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/darwin.nix b/pkgs/by-name/_1/_1password-gui/darwin.nix
index 7c2f24f98be4..f9d1fe913cd9 100644
--- a/pkgs/by-name/_1/_1password-gui/darwin.nix
+++ b/pkgs/by-name/_1/_1password-gui/darwin.nix
@@ -31,5 +31,8 @@ stdenv.mkDerivation {
   # 1Password is notarized.
   dontFixup = true;
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = {
+    command = [ ./update.sh ];
+    supportedFeatures = [ "commit" ];
+  };
 }
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index fabc9108ca5b..732c2b8f07a4 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -157,5 +157,8 @@ stdenv.mkDerivation {
       --add-flags "\''${NIXOS_OZONE_WL:+--ozone-platform-hint=auto}"
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = {
+    command = [ ./update.sh ];
+    supportedFeatures = [ "commit" ];
+  };
 }
