From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] nixos/doc/manual/development/option-types: add extensibility
Date: Tue, 30 Sep 2025 17:03:12 +0000
Message-ID: <447536.patch.82237e4e4a42@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/82237e4e4a42801eada60936d7faf8ac80373a27
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/development/option-types.section.md  | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index b7b9f04acd95..0ef26e0abc29 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -643,9 +643,9 @@ Types are mainly characterized by their `check` and `merge` functions.
     {
       nixThings = mkOption {
         description = "words that start with 'nix'";
-        type = types.str // {
-          check = (x: lib.hasPrefix "nix" x);
-        };
+        type = types.str.extend (final: prev: {
+          check = x: prev.check x && lib.hasPrefix "nix" x;
+        });
       };
     }
     ```
@@ -661,9 +661,14 @@ Types are mainly characterized by their `check` and `merge` functions.
 ## Custom types {#sec-option-types-custom}
 
 Custom types can be created with the `mkOptionType` function. As type
-creation includes some more complex topics such as submodule handling,
+creation includes some advanced topics such as submodule handling,
 it is recommended to get familiar with `types.nix` code before creating
-a new type.
+a new type. If a type needs access to its own resolved attributes,
+accept `self` as the first parameter and place any additional parameters
+after it. For parameterised types, the unapplied form is available as
+`.__constructor__`, ensuring consistent behaviour for argument application
+and `.extend`.
+
 
 The only required parameter is `name`.
 
@@ -749,7 +754,7 @@ The only required parameter is `name`.
 
     `type`
 
-    :   The type function.
+    :   Function to initialize the type with passed values.
 
     `wrapped`
 
