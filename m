From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: backport fixes for failing tests
Date: Mon, 02 Nov 2026 23:27:42 +0000
Message-ID: <582462.patch.3b8e45d7d145@nixpkgs.nixlore.dev>
In-Reply-To: <582462@nixpkgs.nixlore.dev>
References: <582462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582462/commits/3b8e45d7d1451fa319bc840c6ef8a1a8e44b0f09
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master has urllib3-future 2.25.905, which already contains these fixes
---
 .../python-modules/urllib3-future/default.nix      | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 7e4dad81d0d6..c94c60b85f17 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -4,6 +4,7 @@
   brotlicffi,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   hatchling,
   h11,
   isPyPy,
@@ -35,7 +36,20 @@ buildPythonPackage rec {
     hash = "sha256-XYZsnvFe4WNOAGN0TJuJiVVOHh5wElfngTPe6EfVJsE=";
   };
 
+  patches = [
+    # fix gzip responses with trailing garbage on Python with stricter zlib flush()
+    (fetchpatch {
+      url = "https://github.com/jawah/urllib3.future/commit/fe229e326a08f5a41cf26a06a422ae0a2282d5ad.patch";
+      excludes = [ "CHANGES.rst" ];
+      hash = "sha256-W52CVUzBI6JHvTObVOefzgnybDnCo+iGFDURXagpU2k=";
+    })
+  ];
+
   postPatch = ''
+    # https://github.com/jawah/urllib3.future/commit/7adb310b643d0f785e5f7151b1240e9943ad27c8
+    substituteInPlace test/test_ssltransport.py \
+      --replace-fail "SSLTransport(sock, context)" "SSLTransport(sock, context, server_hostname=\"localhost\")"
+
     substituteInPlace pyproject.toml \
       --replace-fail "''''ignore:.*but not measured.*:coverage.exceptions.CoverageWarning''''," "" \
       --replace-fail "''''ignore:.*No data was collected.*:coverage.exceptions.CoverageWarning''''," ""
