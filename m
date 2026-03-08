From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gotrue: drop
Date: Sun, 08 Mar 2026 15:43:17 +0000
Message-ID: <497938.patch.b9a2d58f5b24@nixpkgs.nixlore.dev>
In-Reply-To: <497938@nixpkgs.nixlore.dev>
References: <497938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497938/commits/b9a2d58f5b2465ff8b44f13ead6c1f493f3bdf02
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gotrue` Python package was deprecated upstream and replaced by
`supabase_auth` in December 2024, and has been unmaintained since
August 2025 [1].

[1] https://pypi.org/project/gotrue/
---
 .../python-modules/gotrue/default.nix         | 44 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gotrue/default.nix

diff --git a/pkgs/development/python-modules/gotrue/default.nix b/pkgs/development/python-modules/gotrue/default.nix
deleted file mode 100644
index baa701d1a7ec..000000000000
--- a/pkgs/development/python-modules/gotrue/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  poetry-core,
-  httpx,
-  h2,
-  pydantic,
-  pyjwt,
-  pytest-mock,
-}:
-
-buildPythonPackage rec {
-  pname = "gotrue";
-  version = "2.12.4";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NdLljgZkhjIfTf8AM7MKU9BXx/Q2wVKHEi+gy4MwKbE=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    httpx
-    h2
-    pydantic
-    pyjwt
-    pytest-mock
-  ];
-
-  pythonImportsCheck = [ "gotrue" ];
-
-  # test aren't in pypi package
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/supabase/auth-py";
-    license = lib.licenses.mit;
-    description = "Python Client Library for Supabase Auth";
-    maintainers = with lib.maintainers; [ siegema ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e002522ff19a..6f7ce6487bdc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -221,6 +221,7 @@ mapAliases {
   GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
   google_api_python_client = throw "'google_api_python_client' has been renamed to/replaced by 'google-api-python-client'"; # Converted to throw 2025-10-29
   googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
+  gotrue = throw "'gotrue' has been replaced by 'supabase-auth'"; # Added 2026-03-08
   gpapi = throw "'gpapi' has been superseded by google-api-python-client"; # Added 2025-11-09
   gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
   gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71cde6210b1a..8d347e75e268 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6555,8 +6555,6 @@ self: super: with self; {
 
   gotify = callPackage ../development/python-modules/gotify { };
 
-  gotrue = callPackage ../development/python-modules/gotrue { };
-
   govee-ble = callPackage ../development/python-modules/govee-ble { };
 
   govee-led-wez = callPackage ../development/python-modules/govee-led-wez { };
