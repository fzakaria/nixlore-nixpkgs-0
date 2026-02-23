From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: add style guide rule for Mad Lib code
Date: Mon, 23 Feb 2026 17:37:36 +0000
Message-ID: <493398.patch.41edec6899e6@nixpkgs.nixlore.dev>
In-Reply-To: <493398@nixpkgs.nixlore.dev>
References: <493398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493398/commits/41edec6899e619e79c029897efbcf7a8838da790
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn’t know what to call this kind of code so I came up with a new
term for it: Mad Lib code. Personally, I’ve encountered many pieces of
Mad Lib code that break when certain variables have values that the
author did not anticipate. Hopefully, this style guide rule will help
ensure that we write robust code that works properly in every possible
situation.

Originally, I had used the phrase “call an appropriate function or
functions” instead of the phrase “include safe guards”. For the Nix
expression language, all of the safe guards would be functions, but I
later realized that that’s not the case for other languages (for
example, you might run the urlencode command or use "${FOO@Q}" when
writing a Bash script).
---
 CONTRIBUTING.md | 54 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 9d2b42e194d2..5953fdd3bd8b 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -682,6 +682,60 @@ If you have any problems with formatting, please ping the [formatting team](http
   As an exception, an explicit conditional expression with null can be used when fixing an important bug without triggering a mass rebuild.
   If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
 
+- In some situations, you may want to write Mad Lib code. Mad Lib code is code that takes a value and embeds it in a new piece of data that will be parsed again later (for example, a Nix expression might embed the value of a variable in a Bash script, a Python script might calculate values and then embed them in a JSON file or a Bash script might dynamically generate a URL). When writing Mad Lib code, always include safe guards to ensure that values are properly escaped (unless doing so would break something):
+
+  ```nix
+  { lib, writeShellScript }:
+  let
+    authors = "Alice and Bob";
+  in
+  writeShellScript "show-author-names" ''
+    printf 'This script was created by %s.\n' ${lib.strings.escapeShellArg authors}
+  ''
+  ```
+
+  instead of
+
+  ```nix
+  { writeShellScript }:
+  let
+    authors = "Alice and Bob";
+  in
+  writeShellScript "show-author-names" ''
+    printf 'This script was created by %s.\n' ${authors}
+  ''
+  ```
+
+  Safe guards should be included even if you believe that a value will never contain anything that needs to be escaped (you might be mistaken, and the situation might change with future code changes).
+
+  Don’t use safe guards if doing so would break something:
+
+  ```nix
+  { writeShellScript }:
+  let
+    bashStrictMode = "set -o errexit -o nounset -o pipefail";
+  in
+  writeShellScript "strict-hello-world" ''
+    ${bashStrictMode}
+
+    echo 'Hello, world!'
+  ''
+  ```
+
+  instead of
+
+  ```nix
+  { lib, writeShellScript }:
+  let
+    bashStrictMode = "set -o errexit -o nounset -o pipefail";
+  in
+  writeShellScript "strict-hello-world" ''
+    ${lib.strings.escapeShellArg bashStrictMode}
+
+    echo 'Hello, world!'
+  ''
+  ```
+
 - Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and _not_ commented in reviews.
   The purpose of this is:
    - to avoid churn as contributors with different style preferences undo each other's changes,
