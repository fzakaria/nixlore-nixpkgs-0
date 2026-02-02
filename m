From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libflux: allow `unused_assignaments`
Date: Mon, 02 Feb 2026 08:15:45 +0000
Message-ID: <486196.patch.7ea2d0aa9a0f@nixpkgs.nixlore.dev>
In-Reply-To: <486196@nixpkgs.nixlore.dev>
References: <486196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486196/commits/7ea2d0aa9a0f92972a98239b3be2f2a34e8ee4b4
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
index 053c8976e6c5..629e5bc4f4f3 100644
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ b/pkgs/servers/nosql/influxdb/default.nix
@@ -29,7 +29,7 @@ let
     # Don't fail on missing code documentation and allow dead_code/lifetime warnings
     postPatch = ''
       substituteInPlace flux-core/src/lib.rs \
-        --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes))]"
+        --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes, unused_assignments))]"
     '';
     sourceRoot = "${src.name}/libflux";
 
