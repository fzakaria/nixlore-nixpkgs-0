From: "Jan van Esdonk" <jan+dev@vanesdonk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb: ignore unused_assignments warnings in libflux dependency
Date: Sun, 01 Feb 2026 13:59:20 +0000
Message-ID: <485941.patch.fa33f4c6e910@nixpkgs.nixlore.dev>
In-Reply-To: <485941@nixpkgs.nixlore.dev>
References: <485941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485941/commits/fa33f4c6e91090016824121c11bdc7c4838b7650
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
index 053c8976e6c5..3e6d72253e61 100644
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ b/pkgs/servers/nosql/influxdb/default.nix
@@ -26,10 +26,11 @@ let
       # https://github.com/influxdata/flux/pull/5542
       ../influxdb2/fix-unsigned-char.patch
     ];
-    # Don't fail on missing code documentation and allow dead_code/lifetime warnings
+
+    # Don't fail on missing code documentation and allow dead_code/lifetime/unused_assignments warnings
     postPatch = ''
       substituteInPlace flux-core/src/lib.rs \
-        --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes))]"
+        --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes, unused_assignments))]"
     '';
     sourceRoot = "${src.name}/libflux";
 
