From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.tsfresh: access pandas-datareader ? meta.problems.unsupportedPython instead of pandas-datareader.disabled
Date: Tue, 06 Oct 2026 08:16:34 +0000
Message-ID: <570803.patch.649fe4dd8e94@nixpkgs.nixlore.dev>
In-Reply-To: <570803@nixpkgs.nixlore.dev>
References: <570803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570803/commits/649fe4dd8e94b32c9fa457bedaaf32fe9db853d9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tsfresh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
index fd4763090c48..bdb71d471b93 100644
--- a/pkgs/development/python-modules/tsfresh/default.nix
+++ b/pkgs/development/python-modules/tsfresh/default.nix
@@ -63,8 +63,8 @@ buildPythonPackage rec {
   ]
   ++ dask.optional-dependencies.dataframe;
 
-  # python-datareader is disabled on Python 3.12+ and is require only for checks.
-  doCheck = !pandas-datareader.disabled;
+  # python-datareader is unsupported on Python 3.12+ and is require only for checks.
+  doCheck = !pandas-datareader ? meta.problems.unsupportedPython;
 
   nativeCheckInputs = [
     pytestCheckHook
