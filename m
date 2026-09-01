From: "Zitrone" <74491719+quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.dirsearch: 0.4.3 -> 0.5.0"
Date: Tue, 01 Sep 2026 04:52:40 +0000
Message-ID: <558670.patch.89649ce998f7@nixpkgs.nixlore.dev>
In-Reply-To: <558670@nixpkgs.nixlore.dev>
References: <558670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558670/commits/89649ce998f7ff39dd4306e76d52449c1a7e0be0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dirsearch/default.nix      | 104 ++++++++++++------
 1 file changed, 71 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
index 825cf0f0843a..fd976d1a8000 100644
--- a/pkgs/development/python-modules/dirsearch/default.nix
+++ b/pkgs/development/python-modules/dirsearch/default.nix
@@ -1,84 +1,122 @@
 {
   lib,
-  beautifulsoup4,
+  fetchFromGitHub,
   buildPythonPackage,
+  python,
+  pytestCheckHook,
+  # deps
+  /*
+    ntlm-auth is in the requirements.txt, however nixpkgs tells me
+    > ntlm-auth has been removed, because it relies on the md4 implementation provided by openssl. Use pyspnego instead.
+    Not sure if pyspnego is a drop in replacement.
+    The simple functionality dirsearch seems not to depend on this package.
+  */
+  #ntlm-auth,
+  #pyspnego,
+  beautifulsoup4,
+  certifi,
+  cffi,
+  chardet,
+  charset-normalizer,
   colorama,
   cryptography,
-  defusedcsv,
   defusedxml,
-  fetchFromGitHub,
-  httpx-ntlm,
-  httpx,
+  idna,
   jinja2,
-  mysql-connector-python,
-  psycopg2-binary,
+  markupsafe,
   pyopenssl,
+  pyparsing,
   pysocks,
-  pytestCheckHook,
-  requests-ntlm,
-  requests-toolbelt,
   requests,
+  requests-ntlm,
   setuptools,
   urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "dirsearch";
-  version = "0.5.0";
-  pyproject = true;
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "maurosoria";
     repo = "dirsearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WKQjtJ5fMVLzX92gOFLqmBLkeM4o2XfVYW9Wz4OmjP4=";
+    hash = "sha256-eXB103qUB3m7V/9hlq2xv3Y3bIz89/pGJsbPZQ+AZXs=";
   };
 
-  pythonRelaxDeps = true;
+  # setup.py does some weird stuff with mktemp
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'os.chdir(env_dir)' "" \
+      --replace-fail 'shutil.copytree(os.path.abspath(os.getcwd()), os.path.join(env_dir, "dirsearch"))' ""
+  '';
 
+  pyproject = true;
   build-system = [ setuptools ];
 
   dependencies = [
+    # maybe needed, see above
+    #pyspnego
+    #ntlm-auth
     beautifulsoup4
+    certifi
+    cffi
+    chardet
+    charset-normalizer
     colorama
-    defusedcsv
+    cryptography
     defusedxml
-    httpx
-    httpx-ntlm
+    idna
     jinja2
+    markupsafe
     pyopenssl
+    pyparsing
     pysocks
     requests
     requests-ntlm
-    requests-toolbelt
     setuptools
+    urllib3
   ];
 
-  optional-dependencies = {
-    db = [
-      mysql-connector-python
-      psycopg2-binary
-    ];
-    mysql = [ mysql-connector-python ];
-    postgresql = [ psycopg2-binary ];
-  };
+  # the library files get installed in the wrong location
+  # and dirsearch.py, __init__.py and db/ are missing
+  postInstall = ''
+    dirsearchpath=$out/lib/python${lib.versions.majorMinor python.version}/site-packages/
+    mkdir -p $dirsearchpath/dirsearch
+    mv $dirsearchpath/{lib,dirsearch}
+    cp $src/{dirsearch,__init__}.py $dirsearchpath/dirsearch
+    cp -r $src/db $dirsearchpath/dirsearch
+  '';
 
+  # tests
   nativeCheckInputs = [
     pytestCheckHook
-  ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
-
+  ];
+  disabledTestPaths = [
+    # needs network?
+    "tests/reports/test_reports.py"
+  ];
   disabledTests = [
-    # AssertionError: 'http' != 'https'
+    # failing for unknown reason
     "test_detect_scheme"
   ];
-
-  pythonImportsCheck = [ "dirsearch" ];
+  pythonRemoveDeps = [
+    # not available, see above
+    "ntlm_auth"
+  ];
+  pythonRelaxDeps = [
+    # version checker doesn't recognize 0.8.0.rc2 as >=0.7.0
+    "defusedxml"
+    # probably not but we don't have old charset-normalizer versions in nixpkgs
+    # and requests also depends on it so we can't just override it with an
+    # older version due to package duplication
+    "charset_normalizer"
+  ];
 
   meta = {
+    changelog = "https://github.com/maurosoria/dirsearch/releases/tag/${finalAttrs.src.tag}";
     description = "Command-line tool for brute-forcing directories and files in webservers, AKA a web path scanner";
     homepage = "https://github.com/maurosoria/dirsearch";
-    changelog = "https://github.com/maurosoria/dirsearch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     mainProgram = "dirsearch";
     maintainers = with lib.maintainers; [ quantenzitrone ];
