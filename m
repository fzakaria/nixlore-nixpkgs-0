From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: provide affiliations to maintainer data
Date: Wed, 30 Sep 2026 16:57:09 +0000
Message-ID: <568731.patch.40660cc7be23@nixpkgs.nixlore.dev>
In-Reply-To: <568731@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731/commits/40660cc7be239922813d8768a0a5abb2400ad91d
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                        |  2 +-
 maintainers/default.nix                | 30 ++++++++++++++++++++++++++
 maintainers/maintainer-list.nix        | 20 +++++++++++++++++
 maintainers/scripts/fix-maintainers.pl |  3 ++-
 maintainers/scripts/get-maintainer.sh  |  2 +-
 5 files changed, 54 insertions(+), 3 deletions(-)
 create mode 100644 maintainers/default.nix

diff --git a/lib/default.nix b/lib/default.nix
index 56baba8708c5..4e8a4b4ab143 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -62,7 +62,7 @@ let
       # packaging
       customisation = callLibs ./customisation.nix;
       derivations = callLibs ./derivations.nix;
-      maintainers = import ../maintainers/maintainer-list.nix;
+      maintainers = (import ../maintainers/default.nix).maintainer-list;
       teams = callLibs ../maintainers/computed-team-list.nix;
       meta = callLibs ./meta.nix;
       versions = callLibs ./versions.nix;
diff --git a/maintainers/default.nix b/maintainers/default.nix
new file mode 100644
index 000000000000..c03dced2b53c
--- /dev/null
+++ b/maintainers/default.nix
@@ -0,0 +1,30 @@
+/*
+  Entry point for evaluation data from maintainer-list.nix:
+  - normalise affiliation metadata
+  - resolve maintainer fixpoint references
+  - prevent infinite transitive reference cycles
+*/
+let
+  inherit (builtins) mapAttrs;
+  lib = import ../lib;
+  dropAffiliation = lib.flip removeAttrs [ "affiliation" ];
+  expandAffiliationData =
+    maintainerBase: affiliationOverride:
+    let
+      fullData = dropAffiliation (maintainerBase // affiliationOverride);
+    in
+    fullData
+    // lib.optionalAttrs (fullData ? fallbackMaintainers) {
+      # drop affiliations from fallbackMaintainers to prevent transitive cycles
+      fallbackMaintainers = map dropAffiliation fullData.fallbackMaintainers;
+    };
+in
+{
+  maintainer-list = mapAttrs (
+    _: m:
+    if m ? affiliation then
+      m // { affiliation = mapAttrs (_: expandAffiliationData m) m.affiliation; }
+    else
+      m
+  ) (lib.fix (self: import ./maintainer-list.nix { inherit self; }));
+}
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2c763bbf13a4..d038d322619a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11,6 +11,18 @@
      email = "address@example.org";
      matrix = "@user:example.org";
      keys = [ { fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333"; } ];
+
+     # external affiliations, see ./README.md
+     affiliation = {
+       "someorg.domain" = {
+         # overrides for any of the properties above
+         email = "address@someorg.com";
+
+         # additional affiliation metadata
+         contactUnresponsive = "contacttype:address";
+         fallbackMaintainers = [ self.someOtherHandle ];
+       };
+     };
    };
    ```
 
@@ -23,6 +35,12 @@
    - `email` is your maintainer email address,
    - `matrix` is your Matrix user ID,
    - `keys` is a list of your PGP/GPG key fingerprints.
+   - `affiliation` is an attrset with:
+     - keys: specifying the affiliated organisation, freeform string or domain name
+     - TODO: keys specifiying a domain name provide a list of permitted maintainer names for verification via HTTPS
+     - values: overriding of parent maintainer metadata, or additional information as in the example
+   - `contactUnresponsive` is a hyperlink URI indicating a contact  at the affiliated organisation in case this maintainer is unresponsive
+   - `fallbackMaintainers` is a list of other nixpkgs maintainer handles from this file that may be contacted or help out if main maintainer is unresponsive
 
    Specifying a GitHub account is required, because:
    - you will get invited to the @NixOS/nixpkgs-maintainers team;
@@ -60,6 +78,8 @@
    documented at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
    file located in the root of the Nixpkgs repo.
 */
+
+{ self }:
 {
   # keep-sorted start case=no numeric=no block=yes
 
diff --git a/maintainers/scripts/fix-maintainers.pl b/maintainers/scripts/fix-maintainers.pl
index c953cff5cc48..d7665677e401 100755
--- a/maintainers/scripts/fix-maintainers.pl
+++ b/maintainers/scripts/fix-maintainers.pl
@@ -6,8 +6,9 @@ use Path::Tiny;
 use strict;
 use warnings;
 
+my $maintainers_entry_point = "../default.nix";
 my $maintainers_list_nix = "../maintainer-list.nix";
-my $maintainers_json = from_json(`nix-instantiate --json --eval --expr 'builtins.fromJSON (builtins.toJSON (import $maintainers_list_nix))'`);
+my $maintainers_json = from_json(`nix-instantiate --json --eval --expr 'builtins.fromJSON (builtins.toJSON (import $maintainers_entry_point).maintainer-list)'`);
 
 STDOUT->autoflush(1);
 
diff --git a/maintainers/scripts/get-maintainer.sh b/maintainers/scripts/get-maintainer.sh
index 3061d2ccc72f..ae21641b4fc5 100755
--- a/maintainers/scripts/get-maintainer.sh
+++ b/maintainers/scripts/get-maintainer.sh
@@ -27,7 +27,7 @@ die() {
 }
 
 listAsJSON() {
-  nix-instantiate --eval --strict --json "${MAINTAINERS_DIR}/maintainer-list.nix"
+  nix-instantiate --eval --strict --json -A maintainer-list "${MAINTAINERS_DIR}/default.nix"
 }
 
 parseArgs() {
