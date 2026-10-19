From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: portable_runner_test now pass
Date: Mon, 19 Oct 2026 21:14:34 +0000
Message-ID: <576126.patch.e18e656a0546@nixpkgs.nixlore.dev>
In-Reply-To: <576126@nixpkgs.nixlore.dev>
References: <576126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576126/commits/e18e656a0546265034ce67de754dbf77bf53b1d5
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2.62, it was skpped due to hanging issues, see
https://github.com/apache/beam/issues/33851

On 2.75, it's no longer an issue.
---
 pkgs/development/python-modules/apache-beam/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 7675694f7d25..0e54fbd2758f 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -245,11 +245,6 @@ buildPythonPackage (finalAttrs: {
     "apache_beam/yaml/yaml_udf_test.py"
     "apache_beam/dataframe/frames_test.py"
 
-    # FIXME Those tests do not terminate due to a grpc error (threading issue)
-    # grpc_status:14, grpc_message:"Cancelling all calls"}"
-    # Upstream issue https://github.com/apache/beam/issues/33851
-    "apache_beam/runners/portability/portable_runner_test.py"
-
     # Pandas 3 behavioral changes in Beam's dataframe module (upstream caps pandas < 2.4):
     # the doctests compare against pandas-version-specific output and the taxiride example
     # relies on DataFrame APIs removed in pandas 3.
