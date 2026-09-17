From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: handle multiple patterns in stripExclude
Date: Thu, 17 Sep 2026 09:40:30 +0000
Message-ID: <564155.patch.6a201c3f5b4a@nixpkgs.nixlore.dev>
In-Reply-To: <564155@nixpkgs.nixlore.dev>
References: <564155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564155/commits/6a201c3f5b4a99e9a8ca18febbb84d3cad54398c
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stripDirs expanded stripExclude as a bash array, but without structured
attrs the attribute is a single space-separated string. A list with more
than one pattern therefore became one pattern that matched nothing, and
no file was excluded from stripping. Split it with concatTo, which
handles both the string and the structured-attrs array form.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/build-support/setup-hooks/strip.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index c0553c05ef99..ab58ad9047b7 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -56,11 +56,11 @@ stripDirs() {
     [ -z "$ranlibCmd" ] && echo "stripDirs: Ranlib command is empty" 1>&2 && exit 1
 
     local pattern
-    if [ -n "${stripExclude:-}" ]; then
-        for pattern in "${stripExclude[@]}"; do
-            excludeFlags+=(-a '!' '(' -name "$pattern" -o -wholename "$prefix/$pattern" ')' )
-        done
-    fi
+    local excludePatterns=()
+    concatTo excludePatterns stripExclude
+    for pattern in "${excludePatterns[@]}"; do
+        excludeFlags+=(-a '!' '(' -name "$pattern" -o -wholename "$prefix/$pattern" ')' )
+    done
 
     local p
     for p in ${paths}; do
