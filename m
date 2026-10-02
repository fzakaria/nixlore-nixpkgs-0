From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: mkLicense include non-nulls
Date: Fri, 02 Oct 2026 13:34:37 +0000
Message-ID: <569454.patch.1a12b81bcf74@nixpkgs.nixlore.dev>
In-Reply-To: <569454@nixpkgs.nixlore.dev>
References: <569454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569454/commits/1a12b81bcf7468129433364bf012d2b19aad3bdc
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fullName`, `spdxId` and `url` are included with `optionalAttrs` if they
are present in `attrs` but they have default values so they are always
present. Check whether they are different from the default value
instead.
---
 lib/licenses/helpers.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index f4f844042eeb..34f34303e046 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -265,14 +265,14 @@ rec {
         ;
       licenseType = "simple";
     }
-    // optionalAttrs (attrs ? spdxId) {
+    // optionalAttrs (spdxId != null) {
       inherit spdxId;
       url = "https://spdx.org/licenses/${spdxId}.html";
     }
-    // optionalAttrs (attrs ? url) {
+    // optionalAttrs (url != null) {
       inherit url;
     }
-    // optionalAttrs (attrs ? fullName) {
+    // optionalAttrs (fullName != null) {
       inherit fullName;
     };
 }
