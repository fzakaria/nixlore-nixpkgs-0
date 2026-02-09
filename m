From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.maintainers: Enforce unique github[Id], email, matrix
Date: Mon, 09 Feb 2026 20:59:29 +0000
Message-ID: <488851.patch.b54233e11c70@nixpkgs.nixlore.dev>
In-Reply-To: <488851@nixpkgs.nixlore.dev>
References: <488851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488851/commits/b54233e11c70b7297611a35454c7616c96439fd3
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainers.nix | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index 600d42054113..685c968e5b1b 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -54,6 +54,32 @@ let
 
   missingGithubIds = lib.concatLists (lib.mapAttrsToList checkMaintainer lib.maintainers);
 
+  uniqueFields = [
+    "github"
+    "githubId"
+    "email"
+    "matrix"
+  ];
+
+  nonUniqueFields = lib.filterAttrs (field: nonUnique: nonUnique != { }) (
+    lib.genAttrs uniqueFields (
+      field:
+      lib.pipe lib.maintainers [
+        (lib.mapAttrsToList (handle: m: m // { inherit handle; }))
+        (lib.groupBy (m: toString (m.${field} or null)))
+        (lib.filterAttrs (v: ms: v != "" && lib.length ms > 1))
+        (lib.mapAttrs (v: ms: map (m: m.handle) ms))
+      ]
+    )
+  );
+
+  uniquenessError =
+    value:
+    if nonUniqueFields == { } then
+      value
+    else
+      throw "lib.maintainers has non-unique fields: ${lib.generators.toPretty { } nonUniqueFields}";
+
   success = pkgs.runCommand "checked-maintainers-success" { } "mkdir $out";
 
   failure =
@@ -73,4 +99,4 @@ let
         exit 1
       '';
 in
-if missingGithubIds == [ ] then success else failure
+uniquenessError (if missingGithubIds == [ ] then success else failure)
