From: "Lucas Tavares" <tavares.lassuncao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeBinaryWrapper: allow empty variables in CL_SOURCE_REGISTRY and ASDF_OUTPUT_TRANSLATIONS
Date: Mon, 05 Oct 2026 19:58:50 +0000
Message-ID: <570607.patch.eef3d8791887@nixpkgs.nixlore.dev>
In-Reply-To: <570607@nixpkgs.nixlore.dev>
References: <570607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570607/commits/eef3d8791887a9a9abed8821cc483734c8448e19
X-GitHub-Login: LucasTavaresA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
index 2001f448264c..580eb215f9dd 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
+++ b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
@@ -335,6 +335,9 @@ assertNoEmptySegment() {
         # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L274
         # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L475
         LUA_PATH|LUA_CPATH|LUA_PATH_*|LUA_CPATH_*) return 0 ;;
+        # In ASDF an empty segment uses the user/system configuration and defaults
+        # https://asdf.common-lisp.dev/asdf.html#Shell_002dfriendly-syntax-for-configuration
+        CL_SOURCE_REGISTRY|ASDF_OUTPUT_TRANSLATIONS) return 0 ;;
     esac
     if [[ "$sep$val$sep" == *"$sep$sep"* ]]; then
         printf '\n%s\n' "#error $flag $env would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled \`$sep\`). This is interpreted as \"search the current directory\" by shells, execvp() and the dynamic linker, see https://github.com/NixOS/nixpkgs/security/advisories/GHSA-p7v3-pr2c-8584. Guard the value with e.g. lib.optionalString (list != [])."
