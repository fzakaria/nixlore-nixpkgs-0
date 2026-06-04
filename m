From: "Jules Lamur" <contact@juleslamur.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: allow to patch the conf file for check phase and warn users
Date: Thu, 04 Jun 2026 21:26:20 +0000
Message-ID: <528138.patch.f7df51ad6d63@nixpkgs.nixlore.dev>
In-Reply-To: <528138@nixpkgs.nixlore.dev>
References: <528138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528138/commits/f7df51ad6d631cf1fbb1ac64f9bf474b90f0a1dc
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple users made reports that the (recently fixed but long broken) check of the
configuration file in the bind service caused them trouble.

These reports were made on the PR fixing the test
(https://github.com/NixOS/nixpkgs/pull/501959) and on a separate issue
(https://github.com/NixOS/nixpkgs/issues/527921).

This commit enhances the user experience regarding this check:
1. Introduce `preCheckConfig`, an option that allows users to patch the
   configuration file during the check phase using bash expressions
   (with, e.g. `substituteInPlace`).
2. Improve error reporting: when the check fails, the output now
   suggests two solutions, disable the check or patching the file during
   the check phase.

Previously, when the check failed, users would see something like this:
```
Checking named configuration file...
/nix/store/...-named.conf:21: parsing failed: file not found
```

Now, they will see:

```
Checking named configuration file...
/nix/store/...-named.conf:21: parsing failed: file not found

Check failed. Is your configuration using impure files?

If your configuration is not checkable in sandbox, you can either:
- Disable the check with 'services.bind.checkConfig = false', or
- Patch your file for the check phase with 'services.bind.preCheckConfig'.
```
---
 nixos/modules/services/networking/bind.nix | 33 +++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 0f1e12058f09..00a9c3485e98 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -87,9 +87,25 @@ let
     name = "named.conf";
     checkPhase = ''
       ${lib.optionalString cfg.checkConfig ''
+        cp $target $TMPDIR/target_unpatched
+
+        echo "Patching named configuration file...";
+        ${cfg.preCheckConfig}
+
         echo "Checking named configuration file...";
         mkdir -p ${testFakeDir}
-        ${lib.getExe' bindPkg "named-checkconf"} -z $target || { exit=$?; cat -n $target; exit $exit; }
+        if ! ${lib.getExe' bindPkg "named-checkconf"} -z $target; then
+          cat -n $target
+          echo
+          echo "Check failed. Is your configuration using impure files?"
+          echo
+          echo "If your configuration is not checkable in sandbox, you can either:"
+          echo "- Disable the check with 'services.bind.checkConfig = false', or"
+          echo "- Patch your file for the check phase with 'services.bind.preCheckConfig'."
+          exit 1
+        fi
+
+        mv $TMPDIR/target_unpatched $target
       ''}
 
       substituteInPlace $target \
@@ -334,6 +350,21 @@ in
           with `configFile`.
         '';
       };
+      preCheckConfig = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        description = ''
+          Run a script during the configuration check phase.
+
+          This can be used to patch the configuration file if, for example, it
+          contains elements not available in the sandbox.
+          The configuration file is located in the variable `$target`.
+        '';
+        example = ''
+          substituteInPlace $target \
+            --replace-fail 'include "/secrets/domain.key"' ""
+        '';
+      };
     };
 
   };
