From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.libvirt: Disable automatic updates from @r-ryantm
Date: Mon, 08 Jun 2026 17:46:50 +0000
Message-ID: <529606.patch.3aed8f71817f@nixpkgs.nixlore.dev>
In-Reply-To: <529606@nixpkgs.nixlore.dev>
References: <529606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529606/commits/3aed8f71817f7a1818f528b3d63efe129ed21f71
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, @r-ryantm opened a pull request that updates the
python3Packages.libvirt package, but not the libvirt package or the
perlPackages.SysVirt package [1]. This is not ideal. It would be better
if @r-ryantm would avoid updating the python3Packages.libvirt package
directly, and instead updated the libvirt package by running its update
script.

Unfortunately, the fact that that pull request [1] was open was
preventing @r-ryantm from opening a pull request which would update all
three of the libvirt-related packages correctly [2].

This change prevents those two problems from happening again in the
future.

[1]: <https://github.com/NixOS/nixpkgs/pull/517865>
[2]: <https://web.archive.org/web/20260608153716/https://nixpkgs-update-logs.nix-community.org/libvirt/2026-06-03.log>
---
 pkgs/development/python-modules/libvirt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/libvirt/default.nix b/pkgs/development/python-modules/libvirt/default.nix
index 1b3768cc2449..2fe88b625886 100644
--- a/pkgs/development/python-modules/libvirt/default.nix
+++ b/pkgs/development/python-modules/libvirt/default.nix
@@ -15,6 +15,11 @@ buildPythonPackage rec {
   version = "12.4.0";
   pyproject = true;
 
+  # @r-ryantm should not try to automatically update this package. Instead,
+  # @r-ryantm should run the update script for the libvirt package. (See the
+  # below comment that’s about enableDefaultUpdateScript).
+  #
+  # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "libvirt";
     repo = "libvirt-python";
