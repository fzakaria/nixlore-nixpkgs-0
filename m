From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: extend documentation on package maintenance
Date: Wed, 10 Dec 2025 17:08:26 +0000
Message-ID: <469653.patch.e02d79df35a8@nixpkgs.nixlore.dev>
In-Reply-To: <469653@nixpkgs.nixlore.dev>
References: <469653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469653/commits/e02d79df35a8f189e62d2a3bef9577cc8484fd0c
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/rke2/README.md         | 115 ++++++++++++++++--
 1 file changed, 102 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
index e511c1a5ef6c..e21a98b954b0 100644
--- a/pkgs/applications/networking/cluster/rke2/README.md
+++ b/pkgs/applications/networking/cluster/rke2/README.md
@@ -16,27 +16,116 @@ version skew policy.
 > Upgrade the server nodes first, one at a time. Once all servers have been upgraded, you may then
 > upgrade agent nodes.
 
-## Release Channels
+## Release Maintenance
+
+This section describes how new RKE2 releases are published in nixpkgs.
+
+Before contributing new RKE2 packages or updating existing packages, make sure that
+
+- New packages build (e.g. `nix-build -A rke2_1_34`)
+- All tests pass (e.g. `nix-build -A rke2_1_34.tests`)
+- You respect the nixpkgs [contributing guidelines](/CONTRIBUTING.md)
+
+### Release Channels
 
 RKE2 has two named release channels, i.e. `stable` and `latest`. Additionally, there exists a
 release channel tied to each Kubernetes minor version, e.g. `v1.32`.
 
 Nixpkgs follows active minor version release channels (typically 4 at a time) and sets aliases for
-`rke2_stable` and `rke2_latest` accordingly.
-
-Patch releases should be backported to the latest stable release branch; however, new minor
-versions are not backported.
+`rke2_stable` and `rke2_latest` accordingly. The [update-script](./update-script.sh) takes care of
+updating the aliases automatically.
 
 For further information visit the
 [RKE2 release channels documentation](https://docs.rke2.io/upgrades/manual_upgrade?_highlight=manua#release-channels).
 
-## EOL Versions
+### Patch Releases
+
+Updates to existing packages should be performed by the update script. In order to update an RKE2
+package, you call the update script and pass it the minor version of the package you want to update.
+
+For example, to update `rke2_1_34`:
+
+```
+./pkgs/applications/networking/cluster/rke2/update-script.sh 34
+```
+
+Patch releases for packages that are also available on the latest stable release channel should be
+backported. The backport PR can be created automatically by adding the `backport release-XX.XX`
+label on the update PR.
+
+### Minor Releases
+
+Every minor release gets a dedicated package in nixpkgs. For example, you would release `rke2_1_35`
+by doing the following:
+
+1. Copy the version information of an existing release, its contents will be updated by the update
+   script later on
+   - `cp -r ./pkgs/applications/networking/cluster/rke2/1_34 ./pkgs/applications/networking/cluster/rke2/1_35`
+2. Add a new package block to [default.nix](./default.nix), you can copy an existing block from a
+   previous release and update the version numbers
+   - `rke2_1_35 = ...`
+3. Run the update script for the new package
+   - `./pkgs/applications/networking/cluster/rke2/update-script.sh 35`
+
+New minor versions are **not** backported to stable release channels.
+
+### Final Patch Releases (EOL)
+
+RKE2 follows Kubernetes' release schedule. In general, there is a final patch release with which a
+minor version enters end-of-life. See Kubernetes'
+[non-active branch history](https://kubernetes.io/releases/patch-releases/#non-active-branch-history)
+for further information. Approximately every 4 months a minor RKE2 version reaches EOL.
+
+Due to the delay between Kubernetes releases and RKE2 releases, the final patch version for RKE2 may
+be released slightly after the EOL date. Usually this is nothing to worry about.
+
+#### Handling EOL on unstable
+
+EOL packages are removed from unstable. The final patch version should not be released on unstable,
+if it has entered end-of-life already.
+
+In order to remove a versioned RKE2 package, create a PR achieving the following:
+
+1. Remove the versioned folder containing the version files
+   - `rm -r ./pkgs/applications/networking/cluster/rke2/1_34`
+2. Remove the package block from [default.nix](../default.nix) (`rke2_1_34 = ...`)
+3. Remove the package reference from
+   [pkgs/top-level/all-packages.nix](/pkgs/top-level/all-packages.nix)
+4. Add a deprecation notice in [pkgs/top-level/aliases.nix](/pkgs/top-level/aliases.nix)
+   - Such as
+     `rke2_1_34 = throw "'rke2_1_34' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-27`
+
+#### Handling EOL on stable
+
+EOL packages should **not** be removed from a stable release branch. Instead we mark stable EOL
+packages as vulnerable due to EOL, like it is also done for EOL JDKs, browser engines, Node.js
+versions, etc.
+
+In order to mark a versioned RKE2 package as vulnerable, override `meta.knownVulnerabilities` on the
+respective package block.
+
+```nix
+{
+  rke2_1_34 =
+    (common (
+      (import ./1_34/versions.nix)
+      // {
+        updateScript = [
+          ./update-script.sh
+          "34"
+        ];
+      }
+    ) extraArgs).overrideAttrs
+      {
+        meta.knownVulnerabilities = [ "rke2_1_34 has reached end-of-life on 2026-10-27" ];
+      };
+}
+```
+
+> [!NOTE]
+> Remember to add "Not-cherry-picked-because: <reason>" in the commit message for commits on stable
+> that are not cherry picked.
 
-Approximately every 4 months a minor RKE2 version reaches EOL. EOL versions should be removed from
-`nixpkgs-unstable`, preferably by throwing with an explanatory message in
-`pkgs/top-level/aliases.nix`. With stable releases, however, it isn't expected that packages will be
-removed. Instead we set `meta.knownVulnerabilities` for stable EOL packages, like it is also done
-for EOL JDKs, browser engines, Node.js versions, etc.
+#### Additional Resources
 
-For further information on the RKE2 lifecycle, see the
-[SUSE Product Support Lifecycle page](https://www.suse.com/lifecycle#rke2).
+- [RKE2 Product Support Lifecycle page](https://www.suse.com/lifecycle#rke2)
