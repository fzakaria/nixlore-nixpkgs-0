From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lix: fail hard when auto-allocate-uids enabled, but experimental feature isn't
Date: Sat, 24 Jan 2026 10:25:56 +0000
Message-ID: <483319.patch.406e7ed5b674@nixpkgs.nixlore.dev>
In-Reply-To: <483319@nixpkgs.nixlore.dev>
References: <483319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483319/commits/406e7ed5b674b2b5d2c7f6b1d9b6e18573f1f322
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I wanted to try out `auto-allocate-uids`, for reviewing a different
PR, but obviously I didn't check the manual and ended up with a system
that couldn't build anything anymore since I had this enabled, but the
experimental feature was turned off.

While one can of course roll back, I think it's trivial enough to check
for this case to prevent others from running into the exact same issue.
---
 nixos/modules/programs/lix.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
index d87ff84eafba..2961e021e998 100644
--- a/nixos/modules/programs/lix.nix
+++ b/nixos/modules/programs/lix.nix
@@ -111,6 +111,19 @@ in
     # Set up the environment variables for running Nix.
     environment.sessionVariables = cfg.envVars;
 
+    assertions = [
+      {
+        assertion =
+          cfg.settings.auto-allocate-uids or false
+          -> builtins.elem "auto-allocate-uids" (
+            cfg.settings.experimental-features or [ ] ++ cfg.settings.extra-experimental-features or [ ]
+          );
+        message = ''
+          Cannot enable `auto-allocate-uids` for Lix when experimental feature `auto-allocate-uids` isn't enabled!
+        '';
+      }
+    ];
+
     nix.nrBuildUsers = lib.mkDefault (
       if cfg.settings.auto-allocate-uids or false then
         0
