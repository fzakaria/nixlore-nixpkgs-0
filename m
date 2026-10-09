From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] {maintainers,lib}/upgradeGroups: init
Date: Fri, 09 Oct 2026 16:57:01 +0000
Message-ID: <572185.patch.c5268625fa37@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185/commits/c5268625fa37e97d19f147cf57f80e87f39f2e5b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                |  1 +
 maintainers/upgrade-groups.nix | 36 ++++++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 maintainers/upgrade-groups.nix

diff --git a/lib/default.nix b/lib/default.nix
index a22b05d483b7..7376f6cd4b31 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -64,6 +64,7 @@ let
       derivations = callLibs ./derivations.nix;
       maintainers = import ../maintainers/maintainer-list.nix;
       teams = callLibs ../maintainers/computed-team-list.nix;
+      upgradeGroups = callLibs ../maintainers/upgrade-groups.nix;
       meta = callLibs ./meta.nix;
       versions = callLibs ./versions.nix;
 
diff --git a/maintainers/upgrade-groups.nix b/maintainers/upgrade-groups.nix
new file mode 100644
index 000000000000..c403a04a895f
--- /dev/null
+++ b/maintainers/upgrade-groups.nix
@@ -0,0 +1,36 @@
+{ lib }:
+
+/*
+  List of upgrade groups.
+
+   ```nix
+   handle = {
+     # Required
+     prTitle = oldPkgs: newPkgs: "PR title that nixpkgs-update will use";
+
+     # Optional
+     meta = {
+       maintainers = with lib.maintainers; [ ];
+       teams = with lib.teams; [ ];
+     };
+   };
+   ```
+
+   where
+
+   - `handle` is the handle you are going to use in nixpkgs expressions,
+   - `prTitle` is the PR title nixpkgs-update will use when opening update PRs
+   - `meta.maintainers` / `meta.teams` correspond to the maintainers/teams that are responsible for the package group
+
+   When editing this file:
+    * keep the list alphabetically sorted
+    * the commit convention for this file are as follows:
+      * `maintainers/upgradeGroups/<handle>: init` for adding a new upgrade group
+      * `maintainers/upgradeGroups/<handle>: drop` for removing an upgrade group
+      * `maintainers/upgradeGroups/<handle>: <...>` for any changes associated with a particular upgrade group
+      * `maintainers/upgradeGroups: <...>` for miscellaneous file-wide changes
+*/
+lib.mapAttrs (name: value: value // { inherit name; }) {
+  # keep-sorted start case=no numeric=no block=yes
+  # keep-sorted end
+}
