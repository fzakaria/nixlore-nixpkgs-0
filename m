From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rainbowstream: drop
Date: Sun, 06 Sep 2026 06:16:16 +0000
Message-ID: <560438.patch.04a481a7f16b@nixpkgs.nixlore.dev>
In-Reply-To: <560438@nixpkgs.nixlore.dev>
References: <560438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560438/commits/04a481a7f16b6f6cde83eecf52a5df810ebee7dd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rainbowstream/default.nix  | 83 -------------------
 .../python-modules/rainbowstream/image.patch  | 18 ----
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 6 files changed, 2 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/development/python-modules/rainbowstream/default.nix
 delete mode 100644 pkgs/development/python-modules/rainbowstream/image.patch

diff --git a/pkgs/development/python-modules/rainbowstream/default.nix b/pkgs/development/python-modules/rainbowstream/default.nix
deleted file mode 100644
index ef28ecfe3b36..000000000000
--- a/pkgs/development/python-modules/rainbowstream/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  arrow,
-  buildPythonPackage,
-  fetchFromGitHub,
-  freetype,
-  glibcLocales,
-  libjpeg,
-  pillow,
-  pocket,
-  pyfiglet,
-  pysocks,
-  python,
-  python-dateutil,
-  requests,
-  twitter,
-  zlib,
-}:
-
-buildPythonPackage {
-  pname = "rainbowstream";
-  version = "1.5.5";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "orakaro";
-    repo = "rainbowstream";
-    # Request for tagging, https://github.com/orakaro/rainbowstream/issues/314
-    rev = "96141fac10675e0775d703f65a59c4477a48c57e";
-    sha256 = "0j0qcc428lk9b3l0cr2j418gd6wd5k4160ham2zn2mmdmxn5bldg";
-  };
-
-  buildInputs = [
-    freetype
-    glibcLocales
-    libjpeg
-    zlib
-  ];
-
-  propagatedBuildInputs = [
-    arrow
-    pillow
-    pocket
-    pyfiglet
-    pysocks
-    python-dateutil
-    requests
-    twitter
-  ];
-
-  patches = [ ./image.patch ];
-
-  postPatch = ''
-    clib=$out/${python.sitePackages}/rainbowstream/image.so
-    substituteInPlace rainbowstream/c_image.py \
-      --replace @CLIB@ $clib
-    sed -i 's/requests.*"/requests"/' setup.py
-  '';
-
-  env.LC_ALL = "en_US.UTF-8";
-
-  postInstall = ''
-    mkdir -p $out/lib
-    cc -fPIC -shared -o $clib rainbowstream/image.c
-    for prog in "$out/bin/"*; do
-      wrapProgram "$prog" \
-        --prefix PYTHONPATH : "$PYTHONPATH"
-    done
-  '';
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "rainbowstream" ];
-
-  meta = {
-    description = "Streaming command-line twitter client";
-    mainProgram = "rainbowstream";
-    homepage = "https://github.com/orakaro/rainbowstream";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/development/python-modules/rainbowstream/image.patch b/pkgs/development/python-modules/rainbowstream/image.patch
deleted file mode 100644
index 215152ae4fb1..000000000000
--- a/pkgs/development/python-modules/rainbowstream/image.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/rainbowstream/c_image.py b/rainbowstream/c_image.py
-index f050150..a0fb77d 100644
---- a/rainbowstream/c_image.py
-+++ b/rainbowstream/c_image.py
-@@ -12,11 +12,7 @@ def call_c():
-     """
-     Call the C program for converting RGB to Ansi colors
-     """
--    library = expanduser('~/.image.so')
--    sauce = join(dirname(__file__), 'image.c')
--    if not exists(library) or getmtime(sauce) > getmtime(library):
--        build = "cc -fPIC -shared -o %s %s" % (library, sauce)
--        os.system(build + " >/dev/null 2>&1")
-+    library = '@CLIB@'
-     image_c = ctypes.cdll.LoadLibrary(library)
-     image_c.init()
-     return image_c.rgb_to_ansi
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d19783d1c385..811b970e4d27 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2180,6 +2180,7 @@ mapAliases {
   radicale3 = throw "'radicale3' has been renamed to/replaced by 'radicale'"; # Converted to throw 2025-10-27
   ragnarwm = throw "'ragnarwm' has been removed as it was broken"; # Added 2026-04-21
   railway-travel = throw "'railway-travel' has been renamed to/replaced by 'diebahn'"; # Converted to throw 2025-10-27
+  rainbowstream = throw "'rainbowstream' has been removed because the Twitter streaming API it depends on was retired"; # Added 2026-09-06
   rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
   rapidsvn = throw "'rapidsvn' has been removed because upstream archived the project after development stopped in August 2021"; # Added 2026-09-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f77732efcb78..b1d06986748d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2763,8 +2763,6 @@ with pkgs;
 
   quota = if stdenv.hostPlatform.isLinux then linuxquota else unixtools.quota;
 
-  rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
-
   rapidgzip = with python3Packages; toPythonApplication rapidgzip;
 
   ratarmount = with python3Packages; toPythonApplication ratarmount;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fac78031fbdb..392f43f60f20 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -648,6 +648,7 @@ mapAliases {
   radian = throw "radian has been promoted to a top-level attribute name: `pkgs.radian`"; # added 2025-05-02
   radicale_infcloud = throw "'radicale_infcloud' has been renamed to/replaced by 'radicale-infcloud'"; # Converted to throw 2025-10-29
   radio_beam = throw "'radio_beam' has been renamed to/replaced by 'radio-beam'"; # Converted to throw 2025-10-29
+  rainbowstream = throw "'rainbowstream' has been removed because the Twitter streaming API it depends on was retired"; # Added 2026-09-06
   random-user-agent = throw "random-user-agent has been removed as it was abandoned upstream in 2018; use fake-useragent instead"; # Added 2025-10-17
   readme_renderer = throw "'readme_renderer' has been renamed to/replaced by 'readme-renderer'"; # Converted to throw 2025-10-29
   readthedocs-sphinx-ext = throw "'readthedocs-sphinx-ext' has been removed because it was archived upstream."; # added 2025-12-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..1af34ca48455 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17709,8 +17709,6 @@ self: super: with self; {
 
   railroad-diagrams = callPackage ../development/python-modules/railroad-diagrams { };
 
-  rainbowstream = callPackage ../development/python-modules/rainbowstream { };
-
   raincloudy = callPackage ../development/python-modules/raincloudy { };
 
   ramlfications = callPackage ../development/python-modules/ramlfications { };
