From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.69.3 -> 2.71.0
Date: Thu, 10 Dec 2026 23:47:32 +0000
Message-ID: <600558.patch.70dac4e1aed8@nixpkgs.nixlore.dev>
In-Reply-To: <600558@nixpkgs.nixlore.dev>
References: <600558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600558/commits/70dac4e1aed87bb8279ce0e8806c4cc8394512ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 4ca82fa261a1ae009f048f2cad30fafa180aff2c)
---
 pkgs/by-name/py/pyfa/package.nix     | 13 ++++--
 pkgs/by-name/py/pyfa/use-pyjwt.patch | 60 ++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/py/pyfa/use-pyjwt.patch

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index d6d9b8e10ebe..5b78cfeff2f4 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -11,7 +11,7 @@
   copyDesktopItems,
 }:
 let
-  version = "2.69.3";
+  version = "2.71.0";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -22,10 +22,15 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     tag = "v${version}";
-    hash = "sha256-HwxTAZd3R8SdnruE6Qq/dAzE7pQw6/Y0vXcFcVsJq7A=";
+    hash = "sha256-Aty2zvxhNQGX1qmC/fB76uY7XBn35XKtqzJaEyoMeBc=";
   };
 
-  patches = [ ./dark-theme-wxpython-4.2-compat.patch ];
+  patches = [
+    ./dark-theme-wxpython-4.2-compat.patch
+    # python-jose is marked insecure (CVE-2026-120459) and has no fixed release
+    # https://github.com/pyfa-org/Pyfa/pull/2835
+    ./use-pyjwt.patch
+  ];
 
   desktopItems = [
     (makeDesktopItem {
@@ -53,7 +58,7 @@ python3Packages.buildPythonApplication rec {
     pyaml
     roman
     numpy
-    python-jose
+    pyjwt
     requests-cache
     pygobject3
   ];
diff --git a/pkgs/by-name/py/pyfa/use-pyjwt.patch b/pkgs/by-name/py/pyfa/use-pyjwt.patch
new file mode 100644
index 000000000000..ced4a397a0eb
--- /dev/null
+++ b/pkgs/by-name/py/pyfa/use-pyjwt.patch
@@ -0,0 +1,60 @@
+Use PyJWT instead of python-jose to validate SSO tokens
+
+python-jose has no release fixing CVE-2026-120459 and is marked insecure in
+nixpkgs. Only the service/esiAccess.py part of the upstream PR is kept.
+
+https://github.com/pyfa-org/Pyfa/pull/2835
+
+diff --git a/service/esiAccess.py b/service/esiAccess.py
+index 1181c176d..11aa3b4aa 100644
+--- a/service/esiAccess.py
++++ b/service/esiAccess.py
+@@ -10,8 +10,9 @@
+ import secrets
+ import hashlib
+ import json
+-from jose import jwt
+-from jose.exceptions import ExpiredSignatureError, JWTError, JWTClaimsError
++import jwt
++from jwt import PyJWK
++from jwt.exceptions import ExpiredSignatureError, InvalidIssuerError, InvalidTokenError, PyJWTError
+ import os
+ import datetime
+ from service.const import EsiSsoMode, EsiEndpoints
+@@ -251,24 +252,30 @@ def validate_eve_jwt(self, jwt_token):
+                   "payload did not have the expected key {}. \nPayload returned "
+                   "from the SSO looks like: {}".format(e, self.jwks))
+ 
+-        jwk_set = next((item for item in jwk_sets if item["alg"] == "RS256"))
++        jwk_set = next((item for item in jwk_sets if item["alg"] == "RS256"), None)
++        if jwk_set is None:
++            raise GenericSsoError("Something went wrong when retrieving the JWK set. The returned "
++                  "payload did not have an RS256 key. \nPayload returned "
++                  "from the SSO looks like: {}".format(self.jwks))
+ 
+         try:
+             return jwt.decode(
+                 jwt_token,
+-                jwk_set,
+-                algorithms=jwk_set["alg"],
++                PyJWK(jwk_set, algorithm="RS256"),
++                algorithms=["RS256"],
+                 issuer=[self.server_base.sso, "https://%s" % self.server_base.sso],
+                 # ignore "aud" claim: https://tweetfleet.slack.com/archives/C30KX8UUX/p1648495011905969
+                 options={"verify_aud": False, "verify_exp": self.settings.get("enforceJwtExpiration")}
+             )
+         except ExpiredSignatureError as e:
+             raise GenericSsoError("The JWT token has expired: {}".format(str(e)))
+-        except JWTError as e:
+-            raise GenericSsoError("The JWT signature was invalid: {}".format(str(e)))
+-        except JWTClaimsError as e:
++        except InvalidIssuerError as e:
+             raise GenericSsoError("The issuer claim was not from login.eveonline.com or "
+                 "https://login.eveonline.com: {}".format(str(e)))
++        except InvalidTokenError as e:
++            raise GenericSsoError("The JWT signature was invalid: {}".format(str(e)))
++        except PyJWTError as e:
++            raise GenericSsoError("The JWT token could not be validated: {}".format(str(e)))
+ 
+     def _before_request(self, ssoChar):
+         if ssoChar:
