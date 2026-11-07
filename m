From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: fix CVE-2026-58273
Date: Sat, 07 Nov 2026 19:42:07 +0000
Message-ID: <584659.patch.e00ef317ddb5@nixpkgs.nixlore.dev>
In-Reply-To: <584659@nixpkgs.nixlore.dev>
References: <584659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584659/commits/e00ef317ddb533e0c6d0cbe85fa35b26817b9fc8
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The /credentials/signurl REST API endpoint reads X-Rucio-Account instead
of the account stored in request.environ['issuer'] by token
authentication. Any authenticated low-privilege user can supply root as
the header value and pass the root-only get_signed_url permission check,
obtaining presigned read/write/delete URLs for arbitrary objects on
cloud-backed RSEs.

Backport the upstream fix (using the authenticated issuer and VO for
signing URLs) as a patch, since there is no fixed 39.x or 40.x release.

https://github.com/rucio/rucio/security/advisories/GHSA-5j9r-fx4x-rpvg
https://github.com/NixOS/nixpkgs/issues/584424

Not-cherry-picked-because: master already contains the fix (rucio 41.5.1 >= 41.0.0rc1)
Assisted-by: GLM 5.3 Fast
---
 pkgs/development/python-modules/rucio/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index 38f5cc59aa8e..ba659cab6d36 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   packaging,
@@ -51,6 +52,18 @@ in
 buildPythonPackage {
   pname = "rucio";
   inherit version src;
+
+  # Fix authorisation bypass on the /credentials/signurl REST API endpoint
+  # (CVE-2026-58273, GHSA-5j9r-fx4x-rpvg)
+  # https://github.com/rucio/rucio/commit/8d9ba31514e6f5dca32b8c1db4738582cb37ec3a
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-58273.patch";
+      url = "https://github.com/rucio/rucio/commit/8d9ba31514e6f5dca32b8c1db4738582cb37ec3a.patch?full_index=1";
+      hash = "sha256-QX+xbnEWGjo+TZqsv+0Px9DCmrQBLfwAsL9Z7qpx+aw=";
+    })
+  ];
+
   pyproject = true;
 
   pythonRelaxDeps = true;
