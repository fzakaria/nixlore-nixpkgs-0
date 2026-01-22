From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: clarify documentation
Date: Thu, 22 Jan 2026 08:27:15 +0000
Message-ID: <482596.patch.5cb855ec2d6a@nixpkgs.nixlore.dev>
In-Reply-To: <482596@nixpkgs.nixlore.dev>
References: <482596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482596/commits/5cb855ec2d6a7ff91055c5d235d8085db6ac571b
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke2/README.md   | 6 ++++--
 pkgs/applications/networking/cluster/rke2/default.nix | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
index e21a98b954b0..9990e04de310 100644
--- a/pkgs/applications/networking/cluster/rke2/README.md
+++ b/pkgs/applications/networking/cluster/rke2/README.md
@@ -33,7 +33,8 @@ release channel tied to each Kubernetes minor version, e.g. `v1.32`.
 
 Nixpkgs follows active minor version release channels (typically 4 at a time) and sets aliases for
 `rke2_stable` and `rke2_latest` accordingly. The [update-script](./update-script.sh) takes care of
-updating the aliases automatically.
+updating the aliases automatically, but these updates **should not be backported** to release
+channels as they can cause breakage on multi-node clusters.
 
 For further information visit the
 [RKE2 release channels documentation](https://docs.rke2.io/upgrades/manual_upgrade?_highlight=manua#release-channels).
@@ -64,7 +65,8 @@ by doing the following:
 2. Add a new package block to [default.nix](./default.nix), you can copy an existing block from a
    previous release and update the version numbers
    - `rke2_1_35 = ...`
-3. Run the update script for the new package
+3. Add the package reference to [pkgs/top-level/all-packages.nix](/pkgs/top-level/all-packages.nix)
+4. Run the update script for the new package
    - `./pkgs/applications/networking/cluster/rke2/update-script.sh 35`
 
 New minor versions are **not** backported to stable release channels.
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 98bc97f7c1c1..440b2d0c2453 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -45,7 +45,7 @@ rec {
     }
   ) extraArgs;
 
-  # Automatically set by update script
+  # Automatically set by update script, changes shouldn't be backported
   rke2_stable = rke2_1_34;
   rke2_latest = rke2_1_35;
 }
