From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.libvirt: Disable default update script
Date: Mon, 08 Jun 2026 17:46:49 +0000
Message-ID: <529606.patch.43b143ae31a8@nixpkgs.nixlore.dev>
In-Reply-To: <529606@nixpkgs.nixlore.dev>
References: <529606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529606/commits/43b143ae31a840d390ea445ea4bcc100a7e24a4b
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this change is to make things a little bit less confusing so
that mistakes are less likely to happen in the future. Before this
change, the python3Packages.libvirt package had an update script, but
that update script should never have been used. Instead, the libvirt
package’s update script should have been used. Getting rid of the
python3Packages.libvirt package’s update script means that people will
no longer be able to run it by accident.
---
 pkgs/development/python-modules/libvirt/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/libvirt/default.nix b/pkgs/development/python-modules/libvirt/default.nix
index 80db6a1845e2..1b3768cc2449 100644
--- a/pkgs/development/python-modules/libvirt/default.nix
+++ b/pkgs/development/python-modules/libvirt/default.nix
@@ -39,6 +39,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # This next line prevents the python3Packages.libvirt package from
+  # automatically having an update script. If you would like to update the
+  # python3Packages.libvirt package, then please run the libvirt package’s
+  # update script. The libvirt package’s update script will update the libvirt
+  # package, the python3Packages.libvirt package and the perlPackages.SysVirt
+  # package.
+  enableDefaultUpdateScript = false;
+
   meta = {
     homepage = "https://libvirt.org/python.html";
     description = "Libvirt Python bindings";
