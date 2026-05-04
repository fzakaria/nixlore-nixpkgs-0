From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] darwin.AvailabilityVersions: 151 -> 155
Date: Mon, 04 May 2026 09:23:03 +0000
Message-ID: <516396.patch.7a629f7c27c9@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/7a629f7c27c9a16af5f611b8638d92b628c10d0a
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/AvailabilityVersions/compare/AvailabilityVersions-151...AvailabilityVersions-155
---
 .../av/AvailabilityVersions/package.nix       | 13 ---
 ...t-setting-an-upper-bound-on-versions.patch | 87 +++++++++++--------
 .../darwin/sourceRelease/versions.json        |  4 +-
 3 files changed, 53 insertions(+), 51 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/package.nix b/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/package.nix
index a1f97f025523..aa2b46e3ecd1 100644
--- a/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/package.nix
+++ b/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/package.nix
@@ -23,18 +23,6 @@ mkAppleDerivation (finalAttrs: {
   buildInputs = [ bashNonInteractive ];
   nativeBuildInputs = [ unifdef ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    declare -a unifdef_sources=(
-      os_availability.modulemap
-      os_availability_private.modulemap
-    )
-    unifdef -x2 -UBUILD_FOR_DRIVERKIT -m $(for x in "''${unifdef_sources[@]}"; do echo templates/$x; done)
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
@@ -101,7 +89,6 @@ mkAppleDerivation (finalAttrs: {
       done
     fi
 
-    cp "$out/share/availability/templates/os_availability.modulemap" "\$dest/include/"
     SCRIPT
     chmod a+x "$out/bin/gen-headers"
 
diff --git a/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch b/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch
index d1d4673e2d72..30250b39e136 100644
--- a/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch
+++ b/pkgs/os-specific/darwin/by-name/av/AvailabilityVersions/patches/0001-Support-setting-an-upper-bound-on-versions.patch
@@ -1,19 +1,19 @@
-From dd3a2378cca465ec783fd792158b2fc11f83722c Mon Sep 17 00:00:00 2001
+From 27627399e0792608bf5249d79c6490e8c77864e1 Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Tue, 2 Jul 2024 20:04:56 -0400
-Subject: [PATCH] Support setting an upper bound on versions
+Date: Thu, 9 Apr 2026 21:12:36 -0400
+Subject: [PATCH] Support-setting-an-upper-bound-on-versions
 
 ---
- availability | 94 ++++++++++++++++++++++++++++++++++------------------
- 1 file changed, 61 insertions(+), 33 deletions(-)
+ availability | 103 ++++++++++++++++++++++++++++++++-------------------
+ 1 file changed, 65 insertions(+), 38 deletions(-)
 
 diff --git a/availability b/availability
-index 8ebd250..5bb9edb 100755
+index 1abd711..bbe9a77 100755
 --- a/availability
 +++ b/availability
-@@ -17,12 +17,34 @@ MIN_PYTHON = (3, 7) #Required for ordered dictionaries as default
- if sys.version_info < MIN_PYTHON:
-     sys.exit("Python %s.%s or later is required.\n" % MIN_PYTHON)
+@@ -20,12 +20,34 @@ if sys.version_info < MIN_PYTHON:
+ 
+ avVersion = "Local"
  
 +
 +def parse_version(ver):
@@ -47,12 +47,16 @@ index 8ebd250..5bb9edb 100755
      def sets(self):             return self.parsedDSL.version_sets
      def platforms(self):        return self.parsedDSL.platforms
  
-@@ -104,12 +126,15 @@ class VersionSetDSL:
+@@ -111,16 +133,18 @@ class VersionSetDSL:
                  self.availability_deprecation_define_name = optionals["availability_deprecation_define_name"]
              if "version_define_name" in optionals:
                  self.availability_define_prefix = f"__{optionals['version_define_name']}_"
--        def add_version(self, version): return self.versions.append(version);
+-        def add_version(self, version):
 +        def add_version(self, version, threshold):
+             if (len(self.versions) > 0) and (self.versions[-1] > version):
+                 print(f"Out of order version {version} for platform {self.name}")
+                 exit(-1)
+-            self.versions.append(version)
 +            if version_older_or_equal(version, threshold):
 +                self.versions.append(version)
          def add_variant(self, variant): return self.variants.append(variant);
@@ -65,25 +69,35 @@ index 8ebd250..5bb9edb 100755
              for line in data.splitlines():
                  line = line.strip().split('#',1)[0]
                  if not line:
-@@ -129,7 +154,7 @@ class VersionSetDSL:
+@@ -140,7 +164,7 @@ class VersionSetDSL:
          def set(self, name, version, uversion):
              platforms = {}
              for (platformName, platform) in self.platforms.items():
 -                if platform.versioned:
 +                if platform.versioned and platform.versions:
-                     platforms[platformName] = platform.versions[-1]
-             version_set                 = {}
-             version_set["name"]         = name
-@@ -138,7 +163,7 @@ class VersionSetDSL:
-             self.version_sets.append(version_set)
-             # TODO add error checking for version decrease
-         def version(self, platform, version):
--            if platform in self.platforms: self.platforms[platform].add_version(VersionSetDSL.Version(version))
-+            if platform in self.platforms: self.platforms[platform].add_version(VersionSetDSL.Version(version), self.threshold)
+                     if platform.midVersionAlias:
+                         platforms[platformName] = platform.versions[-2]
+                     else:
+@@ -159,13 +183,13 @@ class VersionSetDSL:
+                     self.platforms[platform].midVersionAlias = True
+                     aliasVersion = VersionSetDSL.Version(optionals["alias_version"])
+                     if aliasVersion > version:
+-                        self.platforms[platform].add_version(version)
+-                        self.platforms[platform].add_version(aliasVersion)
++                        self.platforms[platform].add_version(version, self.threshold)
++                        self.platforms[platform].add_version(aliasVersion, self.threshold)
+                     else:
+-                        self.platforms[platform].add_version(aliasVersion)
+-                        self.platforms[platform].add_version(version)
++                        self.platforms[platform].add_version(aliasVersion, self.threshold)
++                        self.platforms[platform].add_version(version, self.threshold)
+                 else:
+-                    self.platforms[platform].add_version(version)
++                    self.platforms[platform].add_version(version, self.threshold)
              else:
                  print(f"Unknown platform \"{platform}\"")
                  exit(-1)
-@@ -165,9 +190,8 @@ if not dslContent:
+@@ -192,9 +216,8 @@ if not dslContent:
              parts = line.split()
              if uversion and parts and parts[0] == "set" and parts[3] == uversion:
                  break
@@ -94,7 +108,7 @@ index 8ebd250..5bb9edb 100755
      print("---")
      for set in versions.sets():
          print(f'{set["name"]}:')
-@@ -178,7 +202,8 @@ def print_versions(platform):
+@@ -205,7 +228,8 @@ def print_versions(platform):
      print(" ".join([version.string() for version in versions.platforms()[platform].versions]))
  
  class Preprocessor:
@@ -104,7 +118,7 @@ index 8ebd250..5bb9edb 100755
          bufferedOutput = ""
          with tempfile.NamedTemporaryFile('w') as tmp:
              with open(inputFile, 'r') as input:
-@@ -207,10 +232,10 @@ class Preprocessor:
+@@ -234,10 +258,10 @@ class Preprocessor:
          output.write("\"\"\"\n")
      def VERSION_MAP(self, output):
          sets = []
@@ -117,7 +131,7 @@ index 8ebd250..5bb9edb 100755
          output.write("""
  #include <set>
  #include <array>
-@@ -229,16 +254,16 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
+@@ -256,16 +280,16 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
  }};
  """.format(platform_string, len(sets), ",\n".join(sets)))
      def DYLD_HEADER_VERSIONS(self, output):
@@ -137,7 +151,7 @@ index 8ebd250..5bb9edb 100755
              for version in platform.versions:
                  output.write("#define dyld_platform_version_{}_{}".format(platform.stylized_name, version.symbol()).ljust(56, ' '))
                  output.write("({{ (dyld_build_version_t){{{}, {}{}}}; }})\n".format(platform.platform_define, platform.dyld_version_define_name, version.symbol()))
-@@ -247,14 +272,14 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
+@@ -274,14 +298,14 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
      def ALIAS_VERSION_MACROS(self, output, platformString, newName, oldName, **optionals):
          minVersion =  literal_eval(optionals.get("minVersion", "0x00000000"))
          maxVersion =  literal_eval(optionals.get("maxVersion", "0xFFFFFFFF"))
@@ -155,7 +169,7 @@ index 8ebd250..5bb9edb 100755
              if platform.bleached:
                  output.write(f"#ifndef __APPLE_BLEACH_SDK__\n")
              output.write(f"#ifndef __API_TO_BE_DEPRECATED_{platform.availability_deprecation_define_name}\n")
-@@ -268,16 +293,16 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
+@@ -295,16 +319,16 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
                  output.write(f"#endif /* __APPLE_BLEACH_SDK__ */\n")
              output.write(f"\n");
      def AVAILABILITY_VERSION_DEFINES(self, output):
@@ -178,7 +192,7 @@ index 8ebd250..5bb9edb 100755
                  continue
              if platform.bleached:
                  output.write(f"#ifndef __APPLE_BLEACH_SDK__\n")
-@@ -310,8 +335,8 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
+@@ -340,8 +364,8 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
              output.write(f"   #define __API_UNAVAILABLE_PLATFORM_{displayName} {realName},unavailable\n")
          output.write(f"#if defined(__has_feature) && defined(__has_attribute)\n")
          output.write(f" #if __has_attribute(availability)\n")
@@ -189,7 +203,7 @@ index 8ebd250..5bb9edb 100755
              if platform.bleached:
                  output.write(f"#ifndef __APPLE_BLEACH_SDK__\n")
              writeDefines(platformString, platformString, platform.versioned)
-@@ -327,9 +352,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
+@@ -357,9 +381,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
          output.write(f"#endif /* defined(__has_feature) && defined(__has_attribute) */\n")
      def AVAILABILITY_MACRO_IMPL(self, output, prefix, dispatcher, **optionals):
          av_version_hash = zlib.adler32(avVersion.encode()) # This does not need to cryptographically secure as it is meant to detect accidental failures
@@ -202,7 +216,7 @@ index 8ebd250..5bb9edb 100755
              count = count + len(platform.variants)
          platformList    = []
          argList         = []
-@@ -344,9 +369,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
+@@ -376,9 +400,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
          scoped_availablity = False
          if "scoped_availablity" in optionals and optionals["scoped_availablity"] == "TRUE":
              scoped_availablity=True
@@ -215,8 +229,8 @@ index 8ebd250..5bb9edb 100755
              count = count + len(platform.variants)
          argList = ','.join([f'{macroName}{x}' for x in reversed(range(0, count))])
          if "argCount" in optionals:
-@@ -358,8 +383,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
-             output.write(f"    #define {name}(...) {macroName}_GET_MACRO(__VA_ARGS__,{argList},0)(__VA_ARGS__)\n")
+@@ -400,8 +424,9 @@ static const std::array<VersionSetEntry, {}> sVersionMap = {{{{
+         output.write(f"#endif /* __AVAILABILITY_VERSIONS_VERSION_HASH */\n")
  
  parser = argparse.ArgumentParser()
 +parser.add_argument("--threshold",                          default=False,                      help='Specifies the maximum version (inclusive) included in pre-processed headers')
@@ -226,9 +240,9 @@ index 8ebd250..5bb9edb 100755
      group.add_argument("--{}".format(name), default=False, action='store_true', help="Prints all SDK versions defined for {}".format(name))
      for alias in platform.cmd_aliases:
          group.add_argument("--{}".format(alias), dest=name, default=False, action='store_true', help="Alias for --{}".format(name))
-@@ -367,8 +393,10 @@ group.add_argument("--sets",                                default=False, actio
- group.add_argument("--preprocess",                          nargs=2,                            help=argparse.SUPPRESS)
- args = parser.parse_args()
+@@ -414,8 +439,10 @@ if args.av_version:
+     avVersion = args.av_version
+ 
  
 -if args.sets:                                   print_sets();
 -elif args.preprocess:                           Preprocessor(args.preprocess[0], args.preprocess[1]);
@@ -240,4 +254,5 @@ index 8ebd250..5bb9edb 100755
      for platform in versions.platforms().keys():
          if getattr(args, platform, None):
 -- 
-2.45.2
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 01d7ca859311..af10bb9c0f49 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -1,7 +1,7 @@
 {
   "AvailabilityVersions": {
-    "hash": "sha256-eQ46qHk4AuHA+hRZq1IG2UtvZr/X2vtlOvi6hnG+FyA=",
-    "version": "151"
+    "hash": "sha256-WcRJx/dt4DdEZ+lQBGgLwRYv1zlSwyNeKUTtuKH1fzE=",
+    "version": "155"
   },
   "CarbonHeaders": {
     "hash": "sha256-nIPXnLr21yVnpBhx9K5q3l/nPARA6JL/dED08MeyhP8=",
