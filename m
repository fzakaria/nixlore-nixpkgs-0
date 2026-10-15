From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.*: convert all sha256 to hash in all fetchers
Date: Thu, 15 Oct 2026 08:19:04 +0000
Message-ID: <574354.patch.0f08055dd117@nixpkgs.nixlore.dev>
In-Reply-To: <574354@nixpkgs.nixlore.dev>
References: <574354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574354/commits/0f08055dd1170d0136d9975e593dcefaae122506
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debts/default.nix           | 2 +-
 pkgs/development/python-modules/dogtail/default.nix         | 2 +-
 pkgs/development/python-modules/dopy/default.nix            | 6 +++---
 pkgs/development/python-modules/elevate/default.nix         | 2 +-
 pkgs/development/python-modules/fastdtw/default.nix         | 2 +-
 pkgs/development/python-modules/flake8-polyfill/default.nix | 2 +-
 pkgs/development/python-modules/gdata/default.nix           | 2 +-
 .../python-modules/git-annex-adapter/default.nix            | 2 +-
 pkgs/development/python-modules/grammalecte/default.nix     | 2 +-
 .../python-modules/graphql-server-core/default.nix          | 2 +-
 pkgs/development/python-modules/libasyncns/default.nix      | 2 +-
 pkgs/development/python-modules/markdown-macros/default.nix | 2 +-
 pkgs/development/python-modules/mlrose/default.nix          | 2 +-
 pkgs/development/python-modules/mmpython/default.nix        | 2 +-
 pkgs/development/python-modules/mock-services/default.nix   | 2 +-
 pkgs/development/python-modules/munkres/default.nix         | 2 +-
 pkgs/development/python-modules/obfsproxy/default.nix       | 2 +-
 pkgs/development/python-modules/patch/default.nix           | 2 +-
 pkgs/development/python-modules/piexif/default.nix          | 2 +-
 pkgs/development/python-modules/purepng/default.nix         | 2 +-
 pkgs/development/python-modules/pyatspi/default.nix         | 2 +-
 pkgs/development/python-modules/pynac/default.nix           | 2 +-
 pkgs/development/python-modules/pyparser/default.nix        | 2 +-
 pkgs/development/python-modules/pyramid-mako/default.nix    | 2 +-
 pkgs/development/python-modules/python-packer/default.nix   | 2 +-
 pkgs/development/python-modules/python-twitter/default.nix  | 2 +-
 pkgs/development/python-modules/random2/default.nix         | 2 +-
 pkgs/development/python-modules/rawkit/default.nix          | 2 +-
 pkgs/development/python-modules/rocket-errbot/default.nix   | 2 +-
 pkgs/development/python-modules/rpmfluff/default.nix        | 2 +-
 pkgs/development/python-modules/sip/4.x.nix                 | 2 +-
 pkgs/development/python-modules/sphfile/default.nix         | 2 +-
 pkgs/development/python-modules/stups-zign/default.nix      | 2 +-
 pkgs/development/python-modules/youtube-dl/default.nix      | 2 +-
 34 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/debts/default.nix b/pkgs/development/python-modules/debts/default.nix
index 25d37cc566f1..1cb2ad18211d 100644
--- a/pkgs/development/python-modules/debts/default.nix
+++ b/pkgs/development/python-modules/debts/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "almet";
     repo = "debts";
     rev = "d887bd8b340172d1c9bbcca6426529b8d1c2a241"; # no tags
-    sha256 = "1d66nka81mv9c07mki78lp5hdajqv4cq6aq2k7bh3mhkc5hwnwlg";
+    hash = "sha256-j3LLYWET1gHXmQIrgxnZWKoGy6XoxFkPYGnXgNS0xrQ=";
   };
 
   propagatedBuildInputs = [ jinja2 ];
diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 5cc46af5fd31..426399a703c1 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage {
   # };
   src = fetchurl {
     url = "https://gitlab.com/dogtail/dogtail/raw/released/dogtail-0.9.10.tar.gz";
-    sha256 = "EGyxYopupfXPYtTL9mm9ujZorvh8AGaNXVKBPWsGy3c=";
+    hash = "sha256-EGyxYopupfXPYtTL9mm9ujZorvh8AGaNXVKBPWsGy3c=";
   };
 
   patches = [ ./nix-support.patch ];
diff --git a/pkgs/development/python-modules/dopy/default.nix b/pkgs/development/python-modules/dopy/default.nix
index 68c64292d683..a30d78fa2687 100644
--- a/pkgs/development/python-modules/dopy/default.nix
+++ b/pkgs/development/python-modules/dopy/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  pkgs,
+  fetchFromGitHub,
   buildPythonPackage,
   requests,
   six,
@@ -11,11 +11,11 @@ buildPythonPackage {
   version = "2016-01-04";
   format = "setuptools";
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "Wiredcraft";
     repo = "dopy";
     rev = "cb443214166a4e91b17c925f40009ac883336dc3";
-    sha256 = "0ams289qcgna96aak96jbz6wybs6qb95h2gn8lb4lmx2p5sq4q56";
+    hash = "sha256-pmCCdbmiV0oWRfYJWNLCRi/PzV/SpKmUSco+hhMSuio=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/elevate/default.nix b/pkgs/development/python-modules/elevate/default.nix
index a8ec60f81eec..8624ba41fde7 100644
--- a/pkgs/development/python-modules/elevate/default.nix
+++ b/pkgs/development/python-modules/elevate/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     (fetchpatch {
       # This is for not calling shell wrappers through Python, which fails.
       url = "https://github.com/rkitover/elevate/commit/148b2bf698203ea39c9fe5d635ecd03cd94051af.patch";
-      sha256 = "1ky3z1jxl1g28wbwbx8qq8jgx8sa8pr8s3fdcpdhdx1blw28cv61";
+      hash = "sha256-wWyGBKcr9AbbZc0NjfJFSqP+JMIY9cUXR+IF2mX4w88=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/fastdtw/default.nix b/pkgs/development/python-modules/fastdtw/default.nix
index 9d9175e2f07c..a17ba4c48400 100644
--- a/pkgs/development/python-modules/fastdtw/default.nix
+++ b/pkgs/development/python-modules/fastdtw/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     # Remove when PR 40 merged
     (fetchpatch {
       url = "https://patch-diff.githubusercontent.com/raw/slaypni/fastdtw/pull/40.patch";
-      sha256 = "0xjma0h84bk1n32wgk99rwfc85scp187a7fykhnylmcc73ppal9q";
+      hash = "sha256-OFF17ziMVeotnN4ddVC4TBfEHM8pzcfFsGEugiBQVXY=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/flake8-polyfill/default.nix b/pkgs/development/python-modules/flake8-polyfill/default.nix
index 0e28690bba96..583e9e472815 100644
--- a/pkgs/development/python-modules/flake8-polyfill/default.nix
+++ b/pkgs/development/python-modules/flake8-polyfill/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     (fetchpatch {
       name = "skip-tests.patch";
       url = "https://github.com/PyCQA/flake8-polyfill/commit/3cf414350e82ceb835ca2edbd5d5967d33e9ff35.patch";
-      sha256 = "mElZafodq8dF3wLO/LOqwFb7eLMsPLlEjNSu5AWqets=";
+      hash = "sha256-mElZafodq8dF3wLO/LOqwFb7eLMsPLlEjNSu5AWqets=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/gdata/default.nix b/pkgs/development/python-modules/gdata/default.nix
index d35778905e3f..5c4e88ff184d 100644
--- a/pkgs/development/python-modules/gdata/default.nix
+++ b/pkgs/development/python-modules/gdata/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/gdata-python-client/${pname}-${version}.tar.gz";
-    sha256 = "1dpxl5hwyyqd71avpm5vkvw8fhlvf9liizmhrq9jphhrx0nx5rsn";
+    hash = "sha256-VufSLegZwisTzrD+GGlym0KH+J671LtVOA17z2Gh/bY=";
   };
 
   # Fails with "error: invalid command 'test'"
diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
index 75256dbff9c2..11c84b0f0e7a 100644
--- a/pkgs/development/python-modules/git-annex-adapter/default.nix
+++ b/pkgs/development/python-modules/git-annex-adapter/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     # fix tests with recent versions of git-annex
     (fetchpatch {
       url = "https://github.com/alpernebbi/git-annex-adapter/commit/6c210d828e8a57b12c716339ad1bf15c31cd4a55.patch";
-      sha256 = "17kp7pnm9svq9av4q7hfic95xa1w3z02dnr8nmg14sjck2rlmqsi";
+      hash = "sha256-UeNKs5hMahJetSjbJsAfPKheEosOHky2SnjrVO09d54=";
     })
     (fetchpatch {
       url = "https://github.com/alpernebbi/git-annex-adapter/commit/b78a8f445f1fb5cf34b28512fc61898ef166b5a1.patch";
diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
index 5167b6112731..daadb5e30912 100644
--- a/pkgs/development/python-modules/grammalecte/default.nix
+++ b/pkgs/development/python-modules/grammalecte/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://grammalecte.net/grammalecte/zip/Grammalecte-fr-v${version}.zip";
-    sha256 = "076jv3ywdgqqzg92bfbagc7ypy08xjq5zn4vgna6j9350fkfqhzn";
+    hash = "sha256-9kPspgNlJGmUfZvYX7DsCPjrD3tquSXS+xi/xv3Y0hw=";
   };
 
   patchPhase = ''
diff --git a/pkgs/development/python-modules/graphql-server-core/default.nix b/pkgs/development/python-modules/graphql-server-core/default.nix
index 3b0136326704..7c15632fc2ac 100644
--- a/pkgs/development/python-modules/graphql-server-core/default.nix
+++ b/pkgs/development/python-modules/graphql-server-core/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   patches = [
     (fetchpatch {
       url = "https://github.com/graphql-python/graphql-server-core/commit/865ee9d5602f352c958f6f7e15adbe9abe216784.patch";
-      sha256 = "03p44p4j8rys7mgamh2h9ibbnac2cqwvp5f5hrl2avj2hh0l6j46";
+      hash = "sha256-hkhDAYRCbiVohsWVuzlmgim7VkxQwKpePdpnJMkl5A4=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/libasyncns/default.nix b/pkgs/development/python-modules/libasyncns/default.nix
index c22fdca4296c..52a7edeb17e1 100644
--- a/pkgs/development/python-modules/libasyncns/default.nix
+++ b/pkgs/development/python-modules/libasyncns/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://launchpad.net/libasyncns-python/trunk/${version}/+download/libasyncns-python-${version}.tar.bz2";
-    sha256 = "1q4l71b2h9q756x4pjynp6kczr2d8c1jvbdp982hf7xzv7w5gxqg";
+    hash = "sha256-D/dX+Nm/HwcFSretLQNDTeTPprnWy0u6KQcnKFY4lOA=";
   };
 
   patches = [ ./libasyncns-fix-res-consts.patch ];
diff --git a/pkgs/development/python-modules/markdown-macros/default.nix b/pkgs/development/python-modules/markdown-macros/default.nix
index d3768916c9bf..c689b52b6164 100644
--- a/pkgs/development/python-modules/markdown-macros/default.nix
+++ b/pkgs/development/python-modules/markdown-macros/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     (fetchpatch {
       name = "wnielson-markdown-macros-pull-1.patch";
       url = "https://github.com/wnielson/markdown-macros/commit/e38cba9acb6789cc128f6fe9ca427ba71815a20f.patch";
-      sha256 = "17njbgq2srzkf03ar6yn92frnsbda3g45cdi529fdh0x8mmyxci0";
+      hash = "sha256-ILLua0UdwOaSKLGxQt5QbWmbnUjWm6wGcPNnLfBb0p4=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/mlrose/default.nix b/pkgs/development/python-modules/mlrose/default.nix
index 44d964abff5a..0dbecd7b901f 100644
--- a/pkgs/development/python-modules/mlrose/default.nix
+++ b/pkgs/development/python-modules/mlrose/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     # Fixes compatibility with scikit-learn 0.24.1
     (fetchpatch {
       url = "https://github.com/gkhayes/mlrose/pull/55/commits/19caf8616fc194402678aa67917db334ad02852a.patch";
-      sha256 = "1nivz3bn21nd21bxbcl16a6jmy7y5j8ilz90cjmd0xq4v7flsahf";
+      hash = "sha256-DipN3dkEd9CqZCB9GpEs/vgqjTKBstVXEM0GYdf4O9o=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/mmpython/default.nix b/pkgs/development/python-modules/mmpython/default.nix
index 195fae72773c..fd4a7bad69e4 100644
--- a/pkgs/development/python-modules/mmpython/default.nix
+++ b/pkgs/development/python-modules/mmpython/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://sourceforge.net/projects/mmpython/files/latest/download";
-    sha256 = "1b7qfad3shgakj37gcj1b9h78j1hxlz6wp9k7h76pb4sq4bfyihy";
+    hash = "sha256-HkbvFsGarGsOPDNdbj7tMEh0YFpBsneGnOpBPZpy+Kw=";
     name = "${pname}-${version}.tar.gz";
   };
 
diff --git a/pkgs/development/python-modules/mock-services/default.nix b/pkgs/development/python-modules/mock-services/default.nix
index 84d138e652bb..40ea730c37f0 100644
--- a/pkgs/development/python-modules/mock-services/default.nix
+++ b/pkgs/development/python-modules/mock-services/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     # Fix issues due to internal API breaking in latest versions of requests-mock
     (fetchpatch {
       url = "https://github.com/peopledoc/mock-services/commit/88d3a0c9ef4dd7d5e011068ed2fdbbecc4a1a03a.patch";
-      sha256 = "0a4pwxr33kr525sp8q4mb4cr3n2b51mj2a3052lhg6brdbi4gnms";
+      hash = "sha256-utpH4mp5mQepKGAoIWsoS9iRGVmVYHR1ESXPMXLnlyg=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/munkres/default.nix b/pkgs/development/python-modules/munkres/default.nix
index 45ef902b636a..486218573631 100644
--- a/pkgs/development/python-modules/munkres/default.nix
+++ b/pkgs/development/python-modules/munkres/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     # Remove if https://github.com/bmc/munkres/pull/41 is merged.
     (fetchpatch {
       url = "https://github.com/bmc/munkres/commit/380a0d593a0569a761c4a035edaa4414c3b4b31d.patch";
-      sha256 = "0ga63k68r2080blzi04ajdl1m6xd87mmlqa8hxn9hyixrg1682vb";
+      hash = "sha256-awtkwss9ephsh0hhWutBrZsaaJOKgPjpAgiIjMwcRj0=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/obfsproxy/default.nix b/pkgs/development/python-modules/obfsproxy/default.nix
index 3f262cb7ddd2..5859c052b349 100644
--- a/pkgs/development/python-modules/obfsproxy/default.nix
+++ b/pkgs/development/python-modules/obfsproxy/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchgit {
     url = "https://git.torproject.org/pluggable-transports/obfsproxy.git";
     tag = "${pname}-${version}";
-    sha256 = "04ja1cl8xzqnwrd2gi6nlnxbmjri141bzwa5gybvr44d8h3k2nfa";
+    hash = "sha256-ylkxB0SNkLyXf0XxvwIJMcu6uqXWxCda5hb/jigLShI=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/patch/default.nix b/pkgs/development/python-modules/patch/default.nix
index a2488a6214f6..3fbf7d3eb69c 100644
--- a/pkgs/development/python-modules/patch/default.nix
+++ b/pkgs/development/python-modules/patch/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   src = fetchzip {
     url = "mirror://pypi/p/${pname}/${pname}-${version}.zip";
-    sha256 = "1nj55hvyvzax4lxq7vkyfbw91pianzr3hp7ka7j12pgjxccac50g";
+    hash = "sha256-DxSmGOvyXRHkUfNcOPK3Kt6Q+HJ+7oM7JV397TcsRdo=";
     stripRoot = false;
   };
 
diff --git a/pkgs/development/python-modules/piexif/default.nix b/pkgs/development/python-modules/piexif/default.nix
index 2b819d21e1da..d9ef28dc54fc 100644
--- a/pkgs/development/python-modules/piexif/default.nix
+++ b/pkgs/development/python-modules/piexif/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     # Fix tests with Pillow >= 7.2.0: https://github.com/hMatoba/Piexif/pull/109
     (fetchpatch {
       url = "https://github.com/hMatoba/Piexif/commit/5209b53e9689ce28dcd045f384633378d619718f.patch";
-      sha256 = "0ak571jf76r1vszp2g3cd5c16fz2zkbi43scayy933m5qdrhd8g1";
+      hash = "sha256-4aEGc8OljpG8V0wPEtf84jsTWGlsPHG/3iGb42Q4ZSo=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/purepng/default.nix b/pkgs/development/python-modules/purepng/default.nix
index b59c7ee53a82..eca0fa4dca6f 100644
--- a/pkgs/development/python-modules/purepng/default.nix
+++ b/pkgs/development/python-modules/purepng/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage {
     (fetchpatch {
       name = "fix-py37-stopiteration-in-generators.patch";
       url = "https://github.com/Scondo/purepng/pull/28/commits/62d71dfc2be9ffdc4b3e5f642af0281a8ce8f946.patch";
-      sha256 = "1ag0pji3p012hmj8kadcd0vydv9702188c0isizsi964qcl4va6m";
+      hash = "sha256-1ahNKMPEpKh/1BEwhIIAJ+3mN2isqYlkhSKAO6K84Kk=";
     })
   ];
   patchFlags = [
diff --git a/pkgs/development/python-modules/pyatspi/default.nix b/pkgs/development/python-modules/pyatspi/default.nix
index 651805651b43..54168a01e725 100644
--- a/pkgs/development/python-modules/pyatspi/default.nix
+++ b/pkgs/development/python-modules/pyatspi/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/pyatspi/${lib.versions.majorMinor version}/pyatspi-${version}.tar.xz";
-    sha256 = "Px8HmTX5JlhDMQJcdTGFjetCJFyZO2USH09LAeawRTY=";
+    hash = "sha256-Px8HmTX5JlhDMQJcdTGFjetCJFyZO2USH09LAeawRTY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/pynac/default.nix b/pkgs/development/python-modules/pynac/default.nix
index d4a1e684e0df..e101624c31e7 100644
--- a/pkgs/development/python-modules/pynac/default.nix
+++ b/pkgs/development/python-modules/pynac/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage {
 
   src = fetchurl {
     url = "mirror://sourceforge/project/pynac/pynac/pynac-0.2/pynac-0.2.tar.gz";
-    sha256 = "0avzqqcxl54karjmla9jbsyid98mva36lxahwmrsx5h40ys2ggxp";
+    hash = "sha256-t78ntAcElq5z5VB1aobaFaUWvV4yKVplVpMU2hnGfys=";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
index 57ce2f2f9d9b..d5e2692a921a 100644
--- a/pkgs/development/python-modules/pyparser/default.nix
+++ b/pkgs/development/python-modules/pyparser/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchhg {
     url = "https://keep.imfreedom.org/grim/pyparser";
     rev = "v${version}";
-    sha256 = "0aplb4zdpgbpmaw9qj0vr7qip9q5w7sl1m1lp1nc9jmjfij9i0hf";
+    hash = "sha256-DoKYZHSyysRsuDTUQPXhBacb8ckbSJy4qne92z5Z9Co=";
   };
 
   postPatch = "sed -i 's/parse==/parse>=/' requirements.txt";
diff --git a/pkgs/development/python-modules/pyramid-mako/default.nix b/pkgs/development/python-modules/pyramid-mako/default.nix
index 2d3ad5e364f6..80875cccc5c9 100644
--- a/pkgs/development/python-modules/pyramid-mako/default.nix
+++ b/pkgs/development/python-modules/pyramid-mako/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     # https://github.com/Pylons/pyramid_mako/pull/54
     (fetchpatch {
       url = "https://github.com/Pylons/pyramid_mako/commit/c0f9e7e0146a7f94e35a9401b1519ac8b7765f5b.patch";
-      sha256 = "15swfm0a07bdl32s85426rmjh72jwfasjcrl849ppg035z75q9fx";
+      hash = "sha256-3SVczi8DvHsTQTQzqZXjUhwoazaCFKTFoG0doEB1XJc=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/python-packer/default.nix b/pkgs/development/python-modules/python-packer/default.nix
index e931f0f5ce86..07f4d99a639a 100644
--- a/pkgs/development/python-modules/python-packer/default.nix
+++ b/pkgs/development/python-modules/python-packer/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   patches = fetchpatch {
     url = "${meta.homepage}/commit/de3421bf13bf7c3ec11fe0a381f0944e102b1d97.patch";
     excludes = [ "dev-requirements.txt" ];
-    sha256 = "0rgmkyn7i6y1xs8m75dpl8hq7j2ns2s3dvp7kv9j4zwic93rrlsc";
+    hash = "sha256-TNOcR2KRfyLTnufuNrTQVsiDIaK3lVOR7sGbeKyf9WU=";
   };
 
   propagatedBuildInputs = [ sh ];
diff --git a/pkgs/development/python-modules/python-twitter/default.nix b/pkgs/development/python-modules/python-twitter/default.nix
index 073f4b93809c..11994356a8aa 100644
--- a/pkgs/development/python-modules/python-twitter/default.nix
+++ b/pkgs/development/python-modules/python-twitter/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     # Fix tests. Remove with the next release
     (fetchpatch {
       url = "https://github.com/bear/python-twitter/commit/f7eb83d9dca3ba0ee93e629ba5322732f99a3a30.patch";
-      sha256 = "008b1bd03wwngs554qb136lsasihql3yi7vlcacmk4s5fmr6klqw";
+      hash = "sha256-HNNpcnVFk1mZYnSf6AfFMGqlqRlhYVKKfpbzAdoKCwE=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/random2/default.nix b/pkgs/development/python-modules/random2/default.nix
index 7e97fddbd565..fa62c640a817 100644
--- a/pkgs/development/python-modules/random2/default.nix
+++ b/pkgs/development/python-modules/random2/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     # Patch test suite for python >= 3.9
     (fetchpatch {
       url = "https://github.com/strichter/random2/pull/3/commits/1bac6355d9c65de847cc445d782c466778b94fbd.patch";
-      sha256 = "064137pg1ilv3f9r10123lqbqz45070jca8pjjyp6gpfd0yk74pi";
+      hash = "sha256-8ZIzPWjuPnO9lBcpJsEBhXy8MB0igJCTG5vG8O4ZgRg=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/rawkit/default.nix b/pkgs/development/python-modules/rawkit/default.nix
index ab8fab059acc..253e8d188f1e 100644
--- a/pkgs/development/python-modules/rawkit/default.nix
+++ b/pkgs/development/python-modules/rawkit/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     # Python 3.7 compatibility
     (fetchpatch {
       url = "https://github.com/photoshell/rawkit/commit/663e90afa835d398aedd782c87b8cd0bff64bc9f.patch";
-      sha256 = "1cdw0x9bgk0b5jnpjnmd8jpbaryarr3cjqizq44366qh3l0jycxy";
+      hash = "sha256-vjMvAR0QGzMIwT9iyUbOyme1rkStWnmtLAvMt1IHvLE=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/rocket-errbot/default.nix b/pkgs/development/python-modules/rocket-errbot/default.nix
index cfaf1409480d..d2ca8d428493 100644
--- a/pkgs/development/python-modules/rocket-errbot/default.nix
+++ b/pkgs/development/python-modules/rocket-errbot/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
       # https://github.com/errbotio/rocket/pull/1
       name = "errbotio-rocket-pull-1.patch";
       url = "https://github.com/errbotio/rocket/compare/f1a52fe17164f83bccce5e6a1935fc5071c2265f...d69adcd49de5d78bd80f952a2ee31e6a0bac4e3d.patch";
-      sha256 = "1s668yv5b86b78vbqwhcl44k2l16c9bhk3199yy9hayf0vkxnwif";
+      hash = "sha256-LnLb5wbOK5i8TymMCVdiJlAxCaEMcrw2OsugVbZHxug=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/rpmfluff/default.nix b/pkgs/development/python-modules/rpmfluff/default.nix
index c09407c9219f..04bbefecb556 100644
--- a/pkgs/development/python-modules/rpmfluff/default.nix
+++ b/pkgs/development/python-modules/rpmfluff/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://releases.pagure.org/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "19vnlzma8b0aghdiixk0q3wc10y6306hsnic0qvswaaiki94fss1";
+    hash = "sha256-QWtHUpxRKa43BixaDQ0YxoPA+MBg9hgbfAospOqndqc=";
   };
 
   env.LC_ALL = "en_US.utf-8";
diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
index 8e45810c1875..fab054394bb2 100644
--- a/pkgs/development/python-modules/sip/4.x.nix
+++ b/pkgs/development/python-modules/sip/4.x.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://www.riverbankcomputing.com/static/Downloads/sip/${version}/sip-${version}.tar.gz";
-    sha256 = "04a23cgsnx150xq86w1z44b6vr2zyazysy9mqax0fy346zlr77dk";
+    hash = "sha256-s52T6TdkeAe6wjV57b/yX+RtFiE/cINwByV0qx8bQhE=";
   };
 
   patches = lib.optionals (pythonAtLeast "3.11") [
diff --git a/pkgs/development/python-modules/sphfile/default.nix b/pkgs/development/python-modules/sphfile/default.nix
index 680620637c32..74ca27030dd5 100644
--- a/pkgs/development/python-modules/sphfile/default.nix
+++ b/pkgs/development/python-modules/sphfile/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "mirror://pypi/s/sphfile/${pname}-${version}.tar.gz";
-    sha256 = "1596d801facc2b03a40a1bc67a839701f068a41597059feb82fc9378420c52c0";
+    hash = "sha256-FZbYAfrMKwOkChvGeoOXAfBopBWXBZ/rgvyTeEIMUsA=";
   };
 
   propagatedBuildInputs = [ numpy ];
diff --git a/pkgs/development/python-modules/stups-zign/default.nix b/pkgs/development/python-modules/stups-zign/default.nix
index fd1dd3d24deb..92f7be5c29ee 100644
--- a/pkgs/development/python-modules/stups-zign/default.nix
+++ b/pkgs/development/python-modules/stups-zign/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     # pytest 5 is currently unsupported. Fetch and apply a pr that resolves this.
     (fetchpatch {
       url = "https://github.com/zalando-stups/zign/commit/50140720211e547b0e59f7ddb39a732f0cc73ad7.patch";
-      sha256 = "1zmyvg1z1asaqqsmxvsx0srvxd6gkgavppvg3dblxwhkml01awqk";
+      hash = "sha256-E3MVAK0T8k5XG2/fu9Wbz7S+swZd7141xkqr8MPbvv4=";
     })
   ];
 
diff --git a/pkgs/development/python-modules/youtube-dl/default.nix b/pkgs/development/python-modules/youtube-dl/default.nix
index 0c84d5776008..69c8e6b946f4 100644
--- a/pkgs/development/python-modules/youtube-dl/default.nix
+++ b/pkgs/development/python-modules/youtube-dl/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     (fetchpatch {
       name = "fix-youtube-dl-speed.patch";
       url = "https://github.com/ytdl-org/youtube-dl/compare/57044eacebc6f2f3cd83c345e1b6e659a22e4773...1e677567cd083d43f55daef0cc74e5fa24575ae3.diff";
-      sha256 = "11s0j3w60r75xx20p0x2j3yc4d3yvz99r0572si8b5qd93lqs4pr";
+      hash = "sha256-+RKN6UgNl4WiFqeAnNLffjTC/JCigwtE7+VkYPiQQIc=";
     })
     # The above patch may fail to decode the n-parameter (if, say, YouTube is updated). Failure to decode
     # it blocks the download instead of falling back to the throttled version. The patch below implements
