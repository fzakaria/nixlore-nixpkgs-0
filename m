From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-twitter: drop
Date: Sun, 01 Nov 2026 19:12:37 +0000
Message-ID: <581889.patch.407945086144@nixpkgs.nixlore.dev>
In-Reply-To: <581889@nixpkgs.nixlore.dev>
References: <581889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581889/commits/407945086144cb9d0e10692c26396af1eb42f5b3
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/bear/python-twitter) was
archived on 7 August 2024. There is a note saying that the author is not
maintaining the package.
---
 .../python-modules/python-twitter/default.nix | 69 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-twitter/default.nix

diff --git a/pkgs/development/python-modules/python-twitter/default.nix b/pkgs/development/python-modules/python-twitter/default.nix
deleted file mode 100644
index 11994356a8aa..000000000000
--- a/pkgs/development/python-modules/python-twitter/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  filetype,
-  future,
-  hypothesis,
-  lib,
-  pytestCheckHook,
-  requests,
-  requests-oauthlib,
-  responses,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "python-twitter";
-  version = "3.5";
-
-  pyproject = true;
-  build-system = [ setuptools ];
-
-  src = fetchFromGitHub {
-    owner = "bear";
-    repo = "python-twitter";
-    rev = "v${version}";
-    hash = "sha256-H8FkjeQ6fUz8gC65KlwQOi3zdecBd8M3M4E01oyrzSM=";
-  };
-
-  patches = [
-    # Fix tests. Remove with the next release
-    (fetchpatch {
-      url = "https://github.com/bear/python-twitter/commit/f7eb83d9dca3ba0ee93e629ba5322732f99a3a30.patch";
-      hash = "sha256-HNNpcnVFk1mZYnSf6AfFMGqlqRlhYVKKfpbzAdoKCwE=";
-    })
-  ];
-
-  dependencies = [
-    filetype
-    future
-    requests
-    requests-oauthlib
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    responses
-    hypothesis
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "'pytest-runner'" ""
-  '';
-
-  disabledTests = [
-    # AttributeError: 'FileCacheTest' object has no attribute 'assert_'
-    "test_filecache"
-  ];
-
-  pythonImportsCheck = [ "twitter" ];
-
-  meta = {
-    description = "Python wrapper around the Twitter API";
-    homepage = "https://github.com/bear/python-twitter";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c5d876c2178e..4dafdda0116b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -650,6 +650,7 @@ mapAliases {
   python-qt = throw "python-qt has been removed, because hard to maintain and not required by anything"; # Added 2025-01-14
   python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
   python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
+  python-twitter = throw "'python-twitter' has been removed because it is archived upstream"; # Added 2026-11-01
   python-u2flib-server = throw "'python-u2flib-server' has been removed, since it was broken and archived upstream"; # added 2025-11-08
   python-unrar = unrar; # Added 2026-08-25
   python-unshare = throw "python-unshare was removed as unmaintained since 2016"; # added 2025-05-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee2f0aff8b7c..8c388a0313f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17421,8 +17421,6 @@ self: super: with self; {
 
   python-twitch-client = callPackage ../development/python-modules/python-twitch-client { };
 
-  python-twitter = callPackage ../development/python-modules/python-twitter { };
-
   python-u2flib-host = callPackage ../development/python-modules/python-u2flib-host { };
 
   python-uinput = callPackage ../development/python-modules/python-uinput { };
