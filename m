From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doublecmd: use Lua 5.5
Date: Mon, 05 Oct 2026 19:38:01 +0000
Message-ID: <570599.patch.135668ad80c9@nixpkgs.nixlore.dev>
In-Reply-To: <570599@nixpkgs.nixlore.dev>
References: <570599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570599/commits/135668ad80c9e67e3c69eb3f148dd1a2eb3680ac
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 locally instead of the generic Lua 5.2 compatibility input.
Upstream 1.2.9 has explicit Lua 5.5 dynamic-binding branches for library
initialization, registry indices, and buffer sizing.

Point the Unix default library path at the package's liblua.so symlink
through %COMMANDER_PATH%. Upstream otherwise defaults to liblua5.1.so.0,
which is not provided by the package. Double Commander writes this
default into the user's configuration when it saves settings, so an
absolute store path would pin profiles to an interpreter that can later
be garbage-collected. Saved PathToLibrary settings still take
precedence, and custom interpreters can be supplied through the lua5_5
input.

https://github.com/doublecmd/doublecmd/blob/v1.2.9/src/platform/lua.pas#L718
https://github.com/doublecmd/doublecmd/blob/v1.2.9/src/platform/lua.pas#L956
https://github.com/doublecmd/doublecmd/blob/v1.2.9/src/uglobs.pas#L3990

Related to NixOS/nixpkgs#570322.

Assisted-by: Codex (GPT-6.1-sol)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/do/doublecmd/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index cd53c3ea4198..a9f36abbb117 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -9,10 +9,14 @@
   lazarus,
   libx11,
   libsForQt5,
-  lua,
+  lua5_5,
   writableTmpDirAsHomeHook,
 }:
 
+let
+  lua = lua5_5;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "doublecmd";
   version = "1.2.9";
@@ -42,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath finalAttrs.buildInputs}";
 
   postPatch = ''
+    # Double Commander saves this default into the user's configuration, so use
+    # the symlink installed next to the executable instead of a store path.
+    substituteInPlace src/platform/lua.pas \
+      --replace-fail "LuaDLL = 'liblua5.1.so.0';" "LuaDLL = '%COMMANDER_PATH%/liblua.so';"
     patchShebangs build.sh install/linux/install.sh
     substituteInPlace build.sh \
       --replace-warn '$(which lazbuild)' '"${lazarus}/bin/lazbuild --lazarusdir=${lazarus}/share/lazarus"'
