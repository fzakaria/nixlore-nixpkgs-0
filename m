From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] doc: add section on fetching zig dependencies
Date: Sat, 30 Aug 2025 06:10:04 +0000
Message-ID: <438523.patch.85c36b9a739c@nixpkgs.nixlore.dev>
In-Reply-To: <438523@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523/commits/85c36b9a739c92440e5137d97f73afda2f804181
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/zig.section.md | 23 +++++++++++++++++++++--
 doc/redirects.json       |  3 +++
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md
index e831b70e55ce..a2bd336e91f3 100644
--- a/doc/hooks/zig.section.md
+++ b/doc/hooks/zig.section.md
@@ -13,19 +13,38 @@ In Nixpkgs, `zig` overrides the default build, check and install phases.
   zig,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   # . . .
 
   nativeBuildInputs = [ zig ];
 
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+
   zigBuildFlags = [ "-Dman-pages=true" ];
 
   dontUseZigCheck = true;
 
   # . . .
-}
+})
 ```
 
+## Dependencies {#zig-dependencies}
+
+When packaging Zig applications, use the `fetchDeps` function that is available
+in the Zig compiler package, and set the `zigDeps` attribute to its result.
+
+Zig lazy dependencies are fetched at build time, and this is forbidden behavior
+inside of Nix. Zig versions >= 0.15.1 can deal with this properly, but versions
+before 0.15.1 may not fetch all lazy dependencies properly.
+
+To work around this, specify `manuallyFetchLazyDeps = true;` as an argument to
+`fetchDeps`. This may not work in all cases, such as when lazy dependencies rely
+on differing Zig versions. Updating the upstream Zig version to use a version
+past 0.15.1 can fix this issue.
+
 ## Variables controlling zig {#zig-variables-controlling}
 
 ### `zig` Exclusive Variables {#zig-exclusive-variables}
diff --git a/doc/redirects.json b/doc/redirects.json
index aa574709a71f..3bec3f9866f4 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2880,6 +2880,9 @@
     "index.html#zig-example-code-snippet",
     "index.html#zig-hook-example-code-snippet"
   ],
+  "zig-dependencies": [
+    "index.html#zig-dependencies"
+  ],
   "zig-variables-controlling": [
     "index.html#zig-variables-controlling",
     "index.html#zig-hook-variables-controlling"
