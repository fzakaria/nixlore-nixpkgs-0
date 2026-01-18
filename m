From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dt-schema: remove python override
Date: Sun, 18 Jan 2026 04:10:41 +0000
Message-ID: <481221.patch.f93c2cedfecb@nixpkgs.nixlore.dev>
In-Reply-To: <481221@nixpkgs.nixlore.dev>
References: <481221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481221/commits/f93c2cedfecb677bb644f0b8c63004f9d164a2d9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dt-schema/package.nix | 25 ++-----------------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/dt/dt-schema/package.nix b/pkgs/by-name/dt/dt-schema/package.nix
index 6aacd1306435..3cffc72ca6fe 100644
--- a/pkgs/by-name/dt/dt-schema/package.nix
+++ b/pkgs/by-name/dt/dt-schema/package.nix
@@ -1,26 +1,5 @@
 {
-  python3,
+  python3Packages,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      # see https://github.com/devicetree-org/dt-schema/issues/108
-      jsonschema = super.jsonschema.overridePythonAttrs (old: rec {
-        version = "4.17.3";
-
-        src = old.src.override {
-          inherit version;
-          hash = "sha256-D4ZEN6uLYHa6ZwdFPvj5imoNUSqA6T+KvbZ29zfstg0=";
-        };
-
-        propagatedBuildInputs = with self; [
-          attrs
-          pyrsistent
-        ];
-      });
-    };
-  };
-in
-python.pkgs.toPythonApplication python.pkgs.dtschema
+python3Packages.toPythonApplication python3Packages.dtschema
