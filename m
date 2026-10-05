From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.scipy: relax pybind11
Date: Mon, 05 Oct 2026 01:52:23 +0000
Message-ID: <570347.patch.f05c05f7a023@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/f05c05f7a023b7cc0651baae88fba5aa101e200f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 0ece346c04d8..57c2356bdf9a 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -63,7 +63,12 @@ buildPythonPackage (finalAttrs: {
       excludes = [ "doc/source/building/cross_compilation.rst" ];
     })
   ];
-  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"pybind11>=2.13.2,<3.1.0",' '"pybind11",'
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
     substituteInPlace scipy/meson.build \
       --replace-fail "r = run_command('xcrun', '-sdk', 'macosx', '--show-sdk-version', check: true)" ""
     substituteInPlace scipy/meson.build \
