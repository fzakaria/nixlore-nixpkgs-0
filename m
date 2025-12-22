From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.grapheme: remove
Date: Mon, 22 Dec 2025 21:13:55 +0000
Message-ID: <473415.patch.dc9694db3e60@nixpkgs.nixlore.dev>
In-Reply-To: <473415@nixpkgs.nixlore.dev>
References: <473415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473415/commits/dc9694db3e607828dbd0fe8e2d99eef3101e7fba
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced by `python3Packages.graphemeu` as grapheme is unmaintained upstream.
---
 .../python-modules/grapheme/default.nix       | 29 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/grapheme/default.nix

diff --git a/pkgs/development/python-modules/grapheme/default.nix b/pkgs/development/python-modules/grapheme/default.nix
deleted file mode 100644
index db031939ce2e..000000000000
--- a/pkgs/development/python-modules/grapheme/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "grapheme";
-  version = "0.6.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1jiwc3w05c8kh22s3zk7a8km8na3plqc5zimb2qcyxxy3grbkhj4";
-  };
-
-  # Tests are no available on PyPI
-  # https://github.com/alvinlindstam/grapheme/issues/18
-  doCheck = false;
-
-  pythonImportsCheck = [ "grapheme" ];
-
-  meta = {
-    description = "Python package for grapheme aware string handling";
-    homepage = "https://github.com/alvinlindstam/grapheme";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ creator54 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ce29d1a49961..75982d6ec036 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -203,6 +203,7 @@ mapAliases {
   gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
   gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
   gradient_statsd = throw "'gradient_statsd' has been renamed to/replaced by 'gradient-statsd'"; # Converted to throw 2025-10-29
+  grapheme = throw "'grapheme' has been removed as it is unmaintained upstream. Consider using 'graphemeu' instead."; # Converted to throw 2025-12-22
   grappelli_safe = throw "'grappelli_safe' has been renamed to/replaced by 'grappelli-safe'"; # Converted to throw 2025-10-29
   groestlcoin_hash = throw "'groestlcoin_hash' has been renamed to/replaced by 'groestlcoin-hash'"; # Converted to throw 2025-10-29
   grpc_google_iam_v1 = throw "'grpc_google_iam_v1' has been renamed to/replaced by 'grpc-google-iam-v1'"; # Converted to throw 2025-10-29
