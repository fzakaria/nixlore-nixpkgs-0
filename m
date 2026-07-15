From: "Daniel Trnka" <daniel.trnka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] octoprint: octoprint-firmwarecheck 2021.10.11 -> 2025.7.23
Date: Wed, 15 Jul 2026 21:13:05 +0000
Message-ID: <542368.patch.05b413929921@nixpkgs.nixlore.dev>
In-Reply-To: <542368@nixpkgs.nixlore.dev>
References: <542368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542368/commits/05b4139299214908b37e68c60706c3a17ba0640c
X-GitHub-Login: trnila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The older version doesn't build:

error: Cannot build
'/nix/store/mskcq78390k32mdv04dh5nx1zni3a2ps-python3.14-OctoPrint-FirmwareCheck-2021.10.11.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/593jvkdn49hyn61x87nlwkyglmnfvn4r-python3.14-OctoPrint-FirmwareCheck-2021.10.11
         /nix/store/gfgkgcd7p75k42b90gnl7i0gc8iwyscq-python3.14-OctoPrint-FirmwareCheck-2021.10.11-dist
       Last 25 log lines:
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/6d0k8qdyj1dgvnd13zvgg1l3n9fsimb1-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/translations/messages.pot"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > setup.py build flags: ''
       > Traceback (most recent call last):
       >   File "/build/source/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       > ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "setup.py", line 741, in <module>
       >     setup_parameters = create_plugin_setup_parameters(
       >         identifier=plugin_identifier,
       >     ...<17 lines>...
       >         },
       >     )
       >   File "setup.py", line 620, in create_plugin_setup_parameters
       >     import pkg_resources
       > ModuleNotFoundError: No module named 'pkg_resources'

The newer version doesn't use deprecated `pkg_resources` anymore.
---
 pkgs/by-name/oc/octoprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 2d8ef38811cf..499cb7a8f5e6 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -54,14 +54,14 @@ let
       (self: super: {
         octoprint-firmwarecheck = self.buildPythonPackage rec {
           pname = "OctoPrint-FirmwareCheck";
-          version = "2021.10.11";
+          version = "2025.7.23";
           format = "setuptools";
 
           src = fetchFromGitHub {
             owner = "OctoPrint";
             repo = "OctoPrint-FirmwareCheck";
             rev = version;
-            hash = "sha256-wqbD82bhJDrDawJ+X9kZkoA6eqGxqJc1Z5dA0EUwgEI=";
+            hash = "sha256-QPchpyeotB5IKbfES74CJlhw3sz8Q1df/+n5dpbrHSs=";
           };
           doCheck = false;
         };
