From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystfel: 0.11.1 -> 0.12.0
Date: Fri, 12 Sep 2025 14:09:01 +0000
Message-ID: <442383.patch.61e7fd5efba2@nixpkgs.nixlore.dev>
In-Reply-To: <442383@nixpkgs.nixlore.dev>
References: <442383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442383/commits/61e7fd5efba28460b304b0c2948db50c418f0094
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/crystfel/default.nix       |  4 ++--
 .../link-to-argp-standalone-if-needed.patch    | 18 +++++++-----------
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
index d495349aa75e..01517c7b0c3d 100644
--- a/pkgs/applications/science/physics/crystfel/default.nix
+++ b/pkgs/applications/science/physics/crystfel/default.nix
@@ -221,10 +221,10 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "crystfel";
-  version = "0.11.1";
+  version = "0.12.0";
   src = fetchurl {
     url = "https://www.desy.de/~twhite/crystfel/crystfel-${version}.tar.gz";
-    sha256 = "sha256-vZuN9dYnowySC/OX0EZB0mbhoBOyRiOWfX9d6sl1lKQ=";
+    sha256 = "sha256-H/caXhsIdgsiat3UTi1QMF9J22dtyEB6YEIn9f8wWB4=";
   };
   nativeBuildInputs = [
     meson
diff --git a/pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch b/pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch
index edadb750ac57..7c3b2b330dd9 100644
--- a/pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch
+++ b/pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch
@@ -1,9 +1,9 @@
 diff --git a/meson.build b/meson.build
-index 4717bb2a..38d8693f 100644
+index e9bea380..53e4373e 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -70,6 +70,12 @@ if cc.has_function('clock_gettime', prefix: '#include <time.h>')
-   conf_data.set10('HAVE_CLOCK_GETTIME', true)
+@@ -206,10 +206,16 @@ if asapodep.found()
+   indexamajig_sources += ['src/im-asapo.c']
  endif
  
 +if build_machine.system() == 'darwin' or build_machine.system() == 'freebsd' or not cc.links('#include <argp.h>\nstatic error_t parse_opt (int key, char *arg, struct argp_state *state) { argp_usage(state); return 0; }; void main() {}')
@@ -12,15 +12,11 @@ index 4717bb2a..38d8693f 100644
 +    argpdep = dependency('', required : false)
 +endif
 +
- if cc.has_function('sched_setaffinity',
-                    prefix: '#include <sched.h>',
-                    args: '-D_GNU_SOURCE')
-@@ -186,7 +192,7 @@ endif
- 
  indexamajig = executable('indexamajig', indexamajig_sources,
-                          dependencies: [mdep, libcrystfeldep, gsldep,
--                                        pthreaddep, zmqdep, asapodep, asapoproddep],
-+                                        pthreaddep, zmqdep, asapodep, asapoproddep, argpdep],
+                          dependencies: [mdep, rtdep, libcrystfeldep, gsldep,
+                                         pthreaddep, zmqdep, asapodep, asapoproddep,
+-                                        fftwdep, cjsondep],
++                                        fftwdep, cjsondep, argpdep],
                           install: true,
                           install_rpath: crystfel_rpath)
  
