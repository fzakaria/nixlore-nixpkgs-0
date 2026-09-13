From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dhcpcd: 10.3.2 -> 10.5.2
Date: Sun, 13 Sep 2026 07:57:23 +0000
Message-ID: <562813.patch.276305781481@nixpkgs.nixlore.dev>
In-Reply-To: <562813@nixpkgs.nixlore.dev>
References: <562813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562813/commits/27630578148195b0012311ea37bfcec9a46a72f3
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: R. RyanTM <ryantm-bot@ryantm.com>
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 pkgs/by-name/dh/dhcpcd/package.nix                | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index a23c246cc733..cec093fa0cca 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -522,6 +522,8 @@
 
 - The `image/repart.nix` module now requires users to explicitly enable its use via `image.repart.enable`.
 
+- `dhcpcd` has been updated to 10.5, which hardens its control socket ([CVE-2026-56117](https://nvd.nist.gov/vuln/detail/CVE-2026-56117)). The world-accessible `/run/dhcpcd/unpriv.sock` is gone and `/run/dhcpcd/sock` is only accessible to the `dhcpcd` user, so unprivileged users can no longer query dhcpcd (e.g. `dhcpcd -U`, `dhcpcd --dumplease`). To grant a group access, set `readgroup <group>` (read-only) or `controlgroup <group>` in [](#opt-networking.dhcpcd.extraConfig) **and** add the group to `systemd.services.dhcpcd.serviceConfig.SupplementaryGroups`. Without the latter dhcpcd fails to start.
+
 - `services.selfoss.extraConfig` and `services.selfoss.database` have been removed in favor of the structured [](#opt-services.selfoss.settings) option. When moving the `database` options to `settings`, you should also switch to the upstream naming:
 
   - `type` → [`db_type`](#opt-services.selfoss.settings.db_type)
diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index 713b0342bbfa..1df1cadbdd1c 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dhcpcd";
-  version = "10.3.2";
+  version = "10.5.2";
 
   src = fetchFromGitHub {
     owner = "NetworkConfiguration";
     repo = "dhcpcd";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-tJV533j/nQT/PP5KVPJCgTo0Lu8NNMIGnJBvYUG8ufw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lrV6SaB/HmTptZigZ1Lf28eUPz0igxyT6omZwXDSuGM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
