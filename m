From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.narwhals: fix build
Date: Tue, 19 May 2026 13:58:24 +0000
Message-ID: <521951.patch.196fb797f1ef@nixpkgs.nixlore.dev>
In-Reply-To: <521951@nixpkgs.nixlore.dev>
References: <521951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521951/commits/196fb797f1ef7d09aefe38ebfd5d9e214c7c5b11
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

narwhals does not build on staging-next: a test checking for a specific
error message fails, because that error message has changed (likely
triggered by the polars upgrade to 1.40.1).

Apply upstream's fix, and apply two previous test fixes to get that last
commit to apply. The other two commits update warnings ignored by the
tests.

This makes the tests pass, but I have not further tested the result.
Bumping narwhals to at least 2.20.0 may be a better fix.
---
 .../python-modules/narwhals/default.nix       | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index 09c0e3768645..6b39d0a016a3 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -5,6 +5,7 @@
   dask,
   duckdb,
   fetchFromGitHub,
+  fetchpatch2,
   hatchling,
   hypothesis,
   ibis-framework,
@@ -32,6 +33,26 @@ buildPythonPackage rec {
     hash = "sha256-k7CeM8Q4JgKbkLisAaVrljro4diOf0K0immek6AI0vM=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-dask-deprecationwarning.patch";
+      url = "https://github.com/narwhals-dev/narwhals/commit/254655af21872e8127f7fee9a9afbfb279f1eda2.patch?full_index=1";
+      # Exclude unrelated change to non-test code.
+      includes = [ "pyproject.toml" ];
+      hash = "sha256-tgz0b08P36CENOYFBILbicHhdB4BytXgFQk3nIxpw0A=";
+    })
+    (fetchpatch2 {
+      name = "fix-dask-deprecationwarning.patch";
+      url = "https://github.com/narwhals-dev/narwhals/commit/b92d5a840e08bdf7806947ffde27de856900c5ab.patch?full_index=1";
+      hash = "sha256-2lct6/MfViKnRjpEehNKqF6zdZVIkXi7tYxycDh/Hn8=";
+    })
+    (fetchpatch2 {
+      name = "ignore-polars-deprecation-warning-in-tests.patch";
+      url = "https://github.com/narwhals-dev/narwhals/commit/fb798716eb5f8835096d8f88d422baae2b22b3ce.patch?full_index=1";
+      hash = "sha256-pWi0y4S48aADJ1MA3kB9FsLuoA+HfZp5+AgEn69pUuA=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   optional-dependencies = {
