From: "FelixSchausberger" <131732042+FelixSchausberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb: replace deprecated usize::max_value in libflux with usize::MAX
Date: Mon, 02 Nov 2026 09:19:03 +0000
Message-ID: <582154.patch.e23551a92a0c@nixpkgs.nixlore.dev>
In-Reply-To: <582154@nixpkgs.nixlore.dev>
References: <582154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582154/commits/e23551a92a0c94d510fe9250c4c4652aca07d4ec
X-GitHub-Login: FelixSchausberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flux-core defaults to its `strict` feature, which bundles deny(warnings).
Newer rustc versions emit a deprecation warning for the single
`usize::max_value()` call left in flux-core/src/semantic/sub.rs, so the
warn-as-error setup fails the libflux (vendored) and influxdb builds.

Replace the call with the `usize::MAX` associated constant via
substituteInPlace, keeping deny(warnings) active for future warnings.

Signed-off-by: Felix Schausberger <131732042+FelixSchausberger@users.noreply.github.com>
---
 pkgs/by-name/in/influxdb/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix
index ebc43fc75966..bc12aa221613 100644
--- a/pkgs/by-name/in/influxdb/package.nix
+++ b/pkgs/by-name/in/influxdb/package.nix
@@ -31,6 +31,12 @@ let
     postPatch = ''
       substituteInPlace flux-core/src/lib.rs \
         --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes, unused_assignments))]"
+
+      # `usize::max_value()` is deprecated and fails the build here because
+      # flux-core defaults to its `strict` feature, i.e. deny(warnings).
+      # Replace the single remaining call with the `MAX` associated constant.
+      substituteInPlace flux-core/src/semantic/sub.rs \
+        --replace-fail "usize::max_value()" "usize::MAX"
     '';
     sourceRoot = "${finalAttrs.src.name}/libflux";
 
