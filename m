From: "Daniel Trnka" <daniel.trnka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] octoprint: octoprint-filecheck 2024.11.12 -> 2025.7.23
Date: Wed, 15 Jul 2026 21:13:04 +0000
Message-ID: <542368.patch.06456c552015@nixpkgs.nixlore.dev>
In-Reply-To: <542368@nixpkgs.nixlore.dev>
References: <542368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542368/commits/06456c552015334cbf48916fe2e41bf63a994f62
X-GitHub-Login: trnila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The older version doesn't build:

error: Cannot build
'/nix/store/yyh8p4jshjcdr7g5id58rq9nwmf7cflj-python3.14-OctoPrint-FileCheck-2024.11.12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2pbqcazafmw2iplarsxndqdz61df83mz-python3.14-OctoPrint-FileCheck-2024.11.12-dist
         /nix/store/ryyd2dkfqn1mh96xiskvhqsxxdmx8awp-python3.14-OctoPrint-FileCheck-2024.11.12
       Last 25 log lines:
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/v30pa69hcf6ksklsqi3lmzhji8wfsrnf-source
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
       >   File "setup.py", line 745, in <module>
       >     setup_parameters = create_plugin_setup_parameters(
       >         identifier=plugin_identifier,
       >     ...<16 lines>...
       >         },
       >     )
       >   File "setup.py", line 626, in create_plugin_setup_parameters
       >     import pkg_resources
       > ModuleNotFoundError: No module named 'pkg_resources'

The newer version doesn't use deprecated `pkg_resources` anymore.
---
 pkgs/by-name/oc/octoprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index cc85ad38a780..2d8ef38811cf 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -37,14 +37,14 @@ let
       (self: super: {
         octoprint-filecheck = self.buildPythonPackage rec {
           pname = "OctoPrint-FileCheck";
-          version = "2024.11.12";
+          version = "2025.7.23";
           format = "setuptools";
 
           src = fetchFromGitHub {
             owner = "OctoPrint";
             repo = "OctoPrint-FileCheck";
             rev = version;
-            sha256 = "sha256-Y7yvImnYahmrf5GC4c8Ki8IsOZ8r9I4uk8mYBhEQZ28=";
+            sha256 = "sha256-Y3JVfbe+bZz2t65OqdjvVVqTSa0VUPoCaxvE+zQ+Qts=";
           };
           doCheck = false;
         };
