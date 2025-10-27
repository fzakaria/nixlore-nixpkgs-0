From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/apparmor: use `valueMeta` to check submodule option definedness
Date: Mon, 27 Oct 2025 02:00:45 +0000
Message-ID: <456060.patch.8b66d344c918@nixpkgs.nixlore.dev>
In-Reply-To: <456060@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060/commits/8b66d344c918c7610204651ce285908509112a83
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/apparmor.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index 5875d13bf786..d7e9ab7ab162 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -1,4 +1,5 @@
 {
+  options,
   config,
   lib,
   pkgs,
@@ -10,11 +11,6 @@ let
   cfg = config.security.apparmor;
   enabledPolicies = lib.filterAttrs (n: p: p.state != "disable") cfg.policies;
   buildPolicyPath = n: p: lib.defaultTo (pkgs.writeText n p.profile) p.path;
-
-  # Accessing submodule options when not defined results in an error thunk rather than a regular option object
-  # We can emulate the behavior of `<option>.isDefined` by attempting to evaluate it instead
-  # This is required because getting isDefined on a submodule is not possible in global module asserts.
-  submoduleOptionIsDefined = value: (builtins.tryEval value).success;
 in
 
 {
@@ -130,7 +126,9 @@ in
           # which does not recurse into sub-directories.
         }
         {
-          assertion = lib.xor (policyCfg.path != null) (submoduleOptionIsDefined policyCfg.profile);
+          assertion =
+            lib.xor (policyCfg.path != null)
+              options.security.apparmor.policies.valueMeta.attrs.${policyName}.configuration.options.profile.isDefined;
           message = "`security.apparmor.policies.\"${policyName}\"` must define exactly one of either path or profile.";
         }
       ]) cfg.policies
