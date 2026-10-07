From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.97.0 -> 0.101.0
Date: Wed, 07 Oct 2026 02:06:42 +0000
Message-ID: <571145.patch.77d31d564785@nixpkgs.nixlore.dev>
In-Reply-To: <571145@nixpkgs.nixlore.dev>
References: <571145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571145/commits/77d31d56478587ce8a805f4eb1d3653809b44082
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index d11b51be70e5..75b89555f9ac 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fromager";
-  version = "0.97.0";
+  version = "0.101.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = finalAttrs.version;
-    hash = "sha256-u+avrDFOWhpPMXjY5ZlAprjinkUxY1nUqbGtndrbMkY=";
+    hash = "sha256-3zDHBVwjPCwqGFuwXw6+l1tZH4aguoVuwh8O7HuZG2M=";
   };
 
   build-system = with python3Packages; [
@@ -55,15 +55,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # Some tests launch ignored background requests to placeholder URLs. Avoid
-  # backoff retries: https://github.com/python-wheel-build/fromager/pull/1348
+  # Bootstrap tests leave resolver cache warm-up requests unmocked. Avoid
+  # HTTP retry backoffs when those requests fail in the sandbox.
+  # Remove after https://github.com/python-wheel-build/fromager/pull/1362
   env.FROMAGER_HTTP_RETRIES = 0;
 
-  # Tests share repository directories and race during setup:
-  # https://github.com/python-wheel-build/fromager/pull/1349
-  dontUsePytestXdist = true;
-  pytestFlags = [ "--numprocesses=0" ];
-
   pythonImportsCheck = [
     "fromager"
   ];
