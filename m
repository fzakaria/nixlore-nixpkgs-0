From: "Maximilian Bosch" <mb@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] check-meta: fcio-specific errors for unfree/insecure packages
Date: Fri, 30 Jan 2026 11:50:57 +0000
Message-ID: <485299.patch.9e68e1ded996@nixpkgs.nixlore.dev>
In-Reply-To: <485299@nixpkgs.nixlore.dev>
References: <485299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485299/commits/9e68e1ded996f60801b2d41615118ba67d8ffeeb
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PL-132647

Other kinds of packages aren't impacted by the problem, but for two all
suggestions aren't really helpful, i.e.

* the `nixpkgs.config` declarations are replaced by others from the
  platform code (and `nixpkgs.config`-merging is known to be broken).

* most of the time, a user-env doesn't use `<nixpkgs>`, but our channel
  tarball which silently discards unfree/insecure allow-lists in favor
  of platform-defined ones.

* using NIXPKGS_* env-vars often doesn't do what you want because you'd
  have to add it to `fc-agent.service` (and use `sudo -E` on interactive
  use) which is also not entirely obvious.

Yes, carrying a patch around that's non-upstreamable is nasty, but I do
think it's WAY better than giving our ops team and customers
non-actionable suggestions in an error message.
---
 pkgs/stdenv/generic/check-meta.nix | 76 ++++++++++++++++++++++++------
 1 file changed, 61 insertions(+), 15 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 28de9c68110e..97100bf23f7f 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -249,6 +249,50 @@ let
     to ~/.config/nixpkgs/config.nix.
   '';
 
+  remediate_unfree = attrs: ''
+    You can install it anyway by allowing this package, using one of the
+    following methods:
+
+    a) if this happened while building a NixOS config, e.g. by
+       running `fc-manage switch`, you can add ‘${lib.getName attrs}’
+       to `flyingcircus.allowedUnfreePackageNames`, like this:
+
+         {
+           flyingcircus.allowedUnfreePackageNames = [
+             "${lib.getName attrs}"
+           ];
+         }
+
+    b) when using our channel tarballs (e.g. a tarball from the FCIO Hydra or
+       `import <fc> {}`), you can the following declarations to the `import` argument:
+
+         {
+           config.allowedUnfreePackageNames = [
+             "${lib.getName attrs}"
+           ];
+         }
+
+    c) when using nixpkgs directly (e.g. via `import <nixpkgs> {}`), you can add
+       the following declarations to the `import` argument:
+
+         {
+           # to allow ANY unfree package
+           config.allowUnfree = true;
+
+           # to allow ONLY THIS unfree package
+           config.allowUnfreePredicate = pkg: builtins.elem (pkg.pname or (builtins.parseDrvName pkg).name) [
+             "${lib.getName attrs}"
+           ];
+         }
+
+    d) temporarily allowing any unfree package can be enabled via
+
+         $ export NIXPKGS_ALLOW_UNFREE=1
+
+       Please note that this only advisable for interactive use, e.g. for `nix-shell`
+       and should NOT be used for NixOS configurations or user envs.
+  '';
+
   remediate_insecure =
     attrs:
     ''
@@ -258,34 +302,36 @@ let
     + (concatStrings (map (issue: " - ${issue}\n") attrs.meta.knownVulnerabilities))
     + ''
 
-      You can install it anyway by allowing this package, using the
+      You can install it anyway by allowing this package, using one of the
       following methods:
 
-      a) To temporarily allow all insecure packages, you can use an environment
-         variable for a single invocation of the nix tools:
-
-           $ export NIXPKGS_ALLOW_INSECURE=1
-           ${flakeNote}
-      b) for `nixos-rebuild` you can add ‘${getNameWithVersion attrs}’ to
-         `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
-         like so:
+      a) if this happened while building a NixOS config, e.g. by
+         running `fc-manage switch`, you can add ‘${getNameWithVersion attrs}’
+         to `flyingcircus.permittedInsecurePackages`, like this:
 
            {
-             nixpkgs.config.permittedInsecurePackages = [
+             flyingcircus.permittedInsecurePackages = [
                "${getNameWithVersion attrs}"
              ];
            }
 
-      c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
-         ‘${getNameWithVersion attrs}’ to `permittedInsecurePackages` in
-         ~/.config/nixpkgs/config.nix, like so:
+      b) when using nixpkgs directly, you can set `permittedInsecurePackages` like this:
 
            {
-             permittedInsecurePackages = [
+             config.permittedInsecurePackages = [
                "${getNameWithVersion attrs}"
              ];
            }
 
+         This is relevant when importing a channel tarball from Hydra
+         or the machine's nixpkgs (i.e. `import <nixpkgs>`), e.g. in a user env.
+
+      c) temporarily allowing any insecure package can be enabled via
+
+           $ export NIXPKGS_ALLOW_INSECURE=1
+
+         Please note that this only advisable for interactive use, e.g. for `nix-shell`
+         and should NOT be used for NixOS configurations or user envs.
     '';
 
   remediateOutputsToInstall =
@@ -473,7 +519,7 @@ let
       {
         reason = "unfree";
         errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)";
-        remediation = remediate_allowlist "Unfree" (remediate_predicate "allowUnfreePredicate" attrs);
+        remediation = remediate_unfree attrs;
       }
     else if hasBlocklistedLicense attrs then
       {
