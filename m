From: "Daniel Trnka" <daniel.trnka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] octoprint: octoprint-pisupport 2023.10.10 -> 2025.7.23
Date: Wed, 15 Jul 2026 21:13:06 +0000
Message-ID: <542368.patch.e218f8500e93@nixpkgs.nixlore.dev>
In-Reply-To: <542368@nixpkgs.nixlore.dev>
References: <542368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542368/commits/e218f8500e9324e9b2065d5a12fabb60d185f548
X-GitHub-Login: trnila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The older version doesn't build:

error: Cannot build
'/nix/store/s105k9arnp4rrakzf1rfw5jkxiic46vz-python3.14-OctoPrint-PiSupport-2023.10.10.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/231pqjx651jfczhl2cg6l1ci327g36q2-python3.14-OctoPrint-PiSupport-2023.10.10
         /nix/store/46w03kvf241j85kq68jsmswy4anshcw9-python3.14-OctoPrint-PiSupport-2023.10.10-dist
       Last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/y0iq0xvcb5jdv9mg0cka76qrydlz9w27-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/translations/messages.pot"
       > Running phase: patchPhase
       > substituteStream() in derivation python3.14-OctoPrint-PiSupport-2023.10.10: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'octoprint_pi_support/__init__.py')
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
       >   File "setup.py", line 735, in <module>
       >     setup_parameters = create_plugin_setup_parameters(
       >         identifier=plugin_identifier,
       >     ...<21 lines>...
       >         },
       >     )
       >   File "setup.py", line 616, in create_plugin_setup_parameters
       >     import pkg_resources
       > ModuleNotFoundError: No module named 'pkg_resources'

The newer version doesnt use deprecated `pkg_resources` anymore.
---
 pkgs/by-name/oc/octoprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 499cb7a8f5e6..f32213a12e5f 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -70,14 +70,14 @@ let
       (self: super: {
         octoprint-pisupport = self.buildPythonPackage rec {
           pname = "OctoPrint-PiSupport";
-          version = "2023.10.10";
+          version = "2025.7.23";
           format = "setuptools";
 
           src = fetchFromGitHub {
             owner = "OctoPrint";
             repo = "OctoPrint-PiSupport";
             rev = version;
-            hash = "sha256-VSzDoFq4Yn6KOn+RNi1uVJHzH44973kd/VoMjqzyBRA=";
+            hash = "sha256-bXjRGxIwi+UnVts2HO9viOJqa2AmZ/CL7wuoyzRbAEw=";
           };
 
           # requires octoprint itself during tests
