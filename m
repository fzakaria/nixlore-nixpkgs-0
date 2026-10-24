From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pgadmin4: pin flask-security
Date: Sat, 24 Oct 2026 18:33:55 +0000
Message-ID: <578423.patch.e8488f1304df@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/e8488f1304df578369f36b909483f0998b2acf66
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index e35249d42385..d6e13d5e466b 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -27,7 +27,23 @@ let
 
   # keep the scope, as it is used throughout the derivation and tests
   # this also makes potential future overrides easier
-  pythonPackages = python3.pkgs.overrideScope (final: prev: { });
+  pythonPackages = python3.pkgs.overrideScope (
+    final: prev: {
+      # Flask 5.9.4 is not yet compatible with pgadmin <= 9.19
+      # see https://github.com/pgadmin-org/pgadmin4/pull/10933/changes/5d2b52b508d2f29ced846a550a983e94cbfc4afe
+      flask-security = prev.flask-security.overridePythonAttrs (oldAttrs: {
+        version = "5.8.4";
+        src = oldAttrs.src.override {
+          tag = "5.8.4";
+          hash = "sha256-QYRg8ZQeUXVegjfLVNpeZspcOjpIW2VuRWP+VYGp4Dw=";
+        };
+        dependencies = oldAttrs.dependencies ++ [ python3.pkgs.bleach ];
+        preCheck = ''
+          pybabel compile --domain flask_security -d flask_security/translations
+        '';
+      });
+    }
+  );
 
   # don't bother to test kerberos authentication
   # skip tests on macOS which fail due to an error in keyring, see https://github.com/NixOS/nixpkgs/issues/281214
