From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Modules.meson-python: prepare for structuredAttrs
Date: Thu, 25 Dec 2025 15:06:00 +0000
Message-ID: <474130.patch.a01faf3a70fc@nixpkgs.nixlore.dev>
In-Reply-To: <474130@nixpkgs.nixlore.dev>
References: <474130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474130/commits/a01faf3a70fc64a44b66536d8551b31d12c4d5a6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eventually this variable should be quoted, but this is backwards compatible for now.
---
 .../python-modules/meson-python/add-build-flags.sh            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/meson-python/add-build-flags.sh b/pkgs/development/python-modules/meson-python/add-build-flags.sh
index dd31fc453656..8604ba9ebe7c 100644
--- a/pkgs/development/python-modules/meson-python/add-build-flags.sh
+++ b/pkgs/development/python-modules/meson-python/add-build-flags.sh
@@ -1,6 +1,8 @@
 mesonPythonBuildFlagsHook() {
   # Add all of mesonFlags to -Csetup-args for pypa builds
-  for f in $mesonFlags "${mesonFlagsArray[@]}"; do
+  local flagsArray=()
+  concatTo flagsArray mesonFlags mesonFlagsArray
+  for f in "${flagsArray[@]}"; do
     appendToVar pypaBuildFlags "-Csetup-args=$f"
     # This requires pip>23.0.1, see: https://meson-python.readthedocs.io/en/latest/how-to-guides/config-settings.html
     appendToVar pipBuildFlags "--config-settings=setup-args=$f"
