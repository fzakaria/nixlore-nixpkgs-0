From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fstrim: disable by default in containers
Date: Tue, 25 Aug 2026 20:46:54 +0000
Message-ID: <556531.patch.6efa0723244d@nixpkgs.nixlore.dev>
In-Reply-To: <556531@nixpkgs.nixlore.dev>
References: <556531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556531/commits/6efa0723244d9c1f0dee55eab03d02d1ab469ea1
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containers do not manage the underlying block devices, so discarding unused blocks is the responsibility of the host. Running fstrim inside a container is therefore ineffective and may fail when discard operations are unavailable.

Keep fstrim enabled by default on physical hosts and virtual machines, while allowing container users to enable it explicitly when needed.

Signed-off-by: Cryolitia PukNgae <Cryolitia@gmail.com>
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/services/misc/fstrim.nix            | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 687661258f3c..a49de9dffad1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -222,6 +222,8 @@
 
 - `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable, migrate to `services.forgejo-runner`.
 
+- [`services.fstrim.enable`](#opt-services.fstrim.enable) now defaults to `false` when [`boot.isContainer`](#opt-boot.isContainer) is `true`. Containers that rely on periodic TRIM, for example with passed-through SSDs, must explicitly set `services.fstrim.enable = true;`.
+
 - `security.acme` now uses `lego` 5.x.
   Existing ACME account state is migrated automatically.
   If you pass raw `lego` flags through `security.acme.*.extraLegoFlags`, `security.acme.*.extraLegoRunFlags`, or `security.acme.*.extraLegoRenewFlags`, update them for the `lego` 5.x CLI.
diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
index 6e115d99dcd9..cf7cbd3e2764 100644
--- a/nixos/modules/services/misc/fstrim.nix
+++ b/nixos/modules/services/misc/fstrim.nix
@@ -17,7 +17,8 @@ in
       enable = (
         lib.mkEnableOption "periodic SSD TRIM of mounted partitions in background"
         // {
-          default = true;
+          default = !config.boot.isContainer;
+          defaultText = lib.literalExpression "!config.boot.isContainer";
         }
       );
 
