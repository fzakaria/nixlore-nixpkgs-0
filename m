From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] ffms: link to python3Packages
Date: Wed, 07 Oct 2026 07:00:59 +0000
Message-ID: <571200.patch.4d116b88df59@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/4d116b88df59d1f8a89efb7e508ccaddf5a0c69c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffms/package.nix   | 3 ---
 pkgs/top-level/python-packages.nix | 2 ++
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ff/ffms/package.nix b/pkgs/by-name/ff/ffms/package.nix
index c08a0dc11608..f3babb49a2ef 100644
--- a/pkgs/by-name/ff/ffms/package.nix
+++ b/pkgs/by-name/ff/ffms/package.nix
@@ -38,9 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # ffms includes a built-in vapoursynth plugin, see:
   # https://github.com/FFMS/ffms2#avisynth-and-vapoursynth-plugin
-  # Note: in vapoursynth ≥ 74 plugins must be python packages
-  passthru.pythonModule = python3;
-  passthru.requiredPythonModules = [ ];
   postInstall = ''
     pluginsDir="$out/${python3.sitePackages}/vapoursynth/plugins"
     mkdir -p "$pluginsDir"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3fc57620e3af..ef42f9937364 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6201,6 +6201,8 @@ self: super: with self; {
 
   ffmpy = callPackage ../development/python-modules/ffmpy { };
 
+  ffms = toPythonModule (pkgs.ffms.override { python3 = python; });
+
   ffpyplayer = callPackage ../development/python-modules/ffpyplayer { };
 
   fhirpy = callPackage ../development/python-modules/fhirpy { };
