From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] nixos-vars: write a bit more of the docs
Date: Wed, 29 Jul 2026 18:51:58 +0000
Message-ID: <547171.patch.5526a33c4dd9@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/5526a33c4dd9d08adcc70e3f953cca7c5de8b4ee
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/README.md | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
index 73d9d30d01fb..e00fb5697ab4 100644
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ b/pkgs/by-name/ni/nixos-vars/README.md
@@ -200,4 +200,23 @@ Last but not least, backends can set an optional `fileModule` that will be impor
 
 ### Per-backend generator options
 
+Backends will commonly need to define custom per-generator or per-file options. While the latter can already be achieved with the aforementioned `fileModule`, the former needs to currently be done by hand. Since the NixOS module system merges submodules defined in the same location, one can achieve the above as follows:
+
+```nix
+{
+  # Extracted from the age backend
+  options.vars.generators = lib.mkOption {
+    type = lib.types.attrsOf (lib.types.submodule {
+      options.age.identity.host = lib.mkOption {
+        default = config.vars.age.identity.host;
+        type = lib.types.oneOf [ lib.types.str lib.types.path ];
+        description = ''
+          Path to the age private key file for decryption on the host machine
+        '';
+      };
+    });
+  };
+}
+```
+
 ## The vars schema
