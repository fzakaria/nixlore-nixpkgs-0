From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 03:58:22 +0000
Message-ID: <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
In-Reply-To: <537279@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279/commits/143f125da8f3a87c170026bc6c4cccc4d21dc6b8
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://discourse.nixos.org/t/when-is-a-nix-builtin-function-builtins-considered-ready-to-be-used-inside-nixpkgs/35369
---
 doc/functions.md                        |  1 +
 doc/functions/newer-builtins.section.md | 39 +++++++++++++++++++++++++
 doc/redirects.json                      |  3 ++
 3 files changed, 43 insertions(+)
 create mode 100644 doc/functions/newer-builtins.section.md

diff --git a/doc/functions.md b/doc/functions.md
index 5d4a58d50be2..d17bcf20edb1 100644
--- a/doc/functions.md
+++ b/doc/functions.md
@@ -4,6 +4,7 @@ The Nixpkgs repository has several utility functions to manipulate Nix expressio
 
 ```{=include=} sections
 functions/library.md
+functions/newer-builtins.section.md
 functions/generators.section.md
 functions/debug.section.md
 functions/prefer-remote-fetch.section.md
diff --git a/doc/functions/newer-builtins.section.md b/doc/functions/newer-builtins.section.md
new file mode 100644
index 000000000000..7c1131262551
--- /dev/null
+++ b/doc/functions/newer-builtins.section.md
@@ -0,0 +1,39 @@
+# Using Newer Builtins {#sec-newer-builtins}
+
+Newer versions of Nix sometimes create new builtin functions, which can add new functionality or be more efficient versions of existing functions in `lib`.
+However, these new builtins can only be used in limited ways until they have been supported for a significant period of time by all popular implementations of Nix.
+This is because of Nixpkgs' compatibility promise with both older versions of and popular alternate implementations of Nix.
+
+The minimum featureset of Nix that Nixpkgs requires is listed in `lib/minfeatures.nix`.
+In addition to the features explicitly listed, any builtin present in Nix 2.18 is able to be used.
+An evaluation of Nixpkgs with a version of Nix not supporting the requirements will fail.
+There is no specific process for adding new required features.
+
+The usage of functions not within the required features list has to be done with care.
+In general, packages must not use the newer builtin themselves.
+Instead, `lib` can utilize these functions to improve the efficiency of existing functions, while still providing a fallback implementation in Nix for older versions.
+
+```nix
+{
+  # In lib
+  addOne = builtins.addOne or (x: x + 1); # implementation without new builtins
+}
+```
+
+Even when a builtin may be used directly, try to use the applicable `lib` function instead when available.
+Using `lib` functions makes it much easier to evolve their functionality over time, because they are not bound to Nix's strict backwards compatibility policy.
+
+<!--## Builtins From Alternate Nix Implementations {#sec-nix-fork-builtins}
+
+TODO: Fill in this section once the status of PRs like #498999 is determined.
+
+Some implementations of Nix provide additional language builtins that are not present in upstream Nix.
+While useful for improving performance for the users of the implementation, usage of these can be problematic because they bind Nixpkgs to the (possibly varied) implementations of the function.
+These builtins...
+
+Depending on the outcome, some ideas:
+- may be used, provided their behavior matches the calling `lib` function exactly and a fallback implementation remains available indefinitely. They should never be called within packages.
+- must not be used, because we can't make guarantees about their behavior.
+- <omit the section entirely>
+
+-->
diff --git a/doc/redirects.json b/doc/redirects.json
index cf6ab6a33842..b14a09c23105 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -472,6 +472,9 @@
   "chap-overlays": [
     "index.html#chap-overlays"
   ],
+  "sec-newer-builtins": [
+    "index.html#sec-newer-builtins"
+  ],
   "sec-nixpkgs-release-26.11": [
     "release-notes.html#sec-nixpkgs-release-26.11"
   ],
