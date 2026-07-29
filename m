From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] nixos-vars: Add a comment explaining the stub target-host-nixpkgs import
Date: Wed, 29 Jul 2026 18:51:11 +0000
Message-ID: <547171.patch.b9cc6607e1fc@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/b9cc6607e1fcb950a9b18dd6c21bdaa17975b636
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
index 8bdcab9e0b0e..443f686ea742 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
@@ -10,6 +10,16 @@
 { config, pkgs }:
 let
   inherit (pkgs) lib;
+
+  # If the configuration has been evaluated already, simply keep it that way.
+  # Otherwise, evaluate it. The thing is, we need a target-host-compatible copy
+  # of nixpkgs, and I'm not sure where to get one... (the current code reading
+  # it from the nix path is a stub)
+  #
+  # We might additionally also want to support passing already-jsonified
+  # configs, so advanced flakes/npins users can do it at their own pace
+  # (nixos-rebuild supports this!). That's an easy change though, so it's not
+  # worth thinking about just yet.
   cfg =
     if config._type or null == "configuration" then
       config.config.vars
