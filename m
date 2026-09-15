From: "Thomas Gerbet" <thomas.gerbet@3ds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeBinaryWrapper: ignore prefix/suffix empty segment check for LUA_PATH/LUA_CPATH
Date: Tue, 15 Sep 2026 15:37:10 +0000
Message-ID: <563609.patch.2034c6eb27c1@nixpkgs.nixlore.dev>
In-Reply-To: <563609@nixpkgs.nixlore.dev>
References: <563609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563609/commits/2034c6eb27c1f3ce932468b0aa4b00e84d7c4d78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not an issue with Lua, we can allowlist them.

This should resolve the neovim build issue reported in https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-5709248256

(cherry picked from commit d3c88870e907402a78fe16ef299c72c539e7346f)
---
 pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
index fa59cb7d15a3..1d1842fc78c2 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
+++ b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
@@ -328,6 +328,12 @@ assertValidEnvName() {
 assertNoEmptySegment() {
     local flag="$1" env="$2" sep="$3" val="$4"
     [ -n "$sep" ] || return 0
+    case "$env" in
+        # In Lua the loader will substitute the default paths or just ignore the empty segment
+        # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L274
+        # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L475
+        LUA_PATH|LUA_CPATH|LUA_PATH_*|LUA_CPATH_*) return 0 ;;
+    esac
     if [[ "$sep$val$sep" == *"$sep$sep"* ]]; then
         printf '\n%s\n' "#error $flag $env would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled \`$sep\`). This is interpreted as \"search the current directory\" by shells, execvp() and the dynamic linker, see https://github.com/NixOS/nixpkgs/security/advisories/GHSA-p7v3-pr2c-8584. Guard the value with e.g. lib.optionalString (list != [])."
     fi
