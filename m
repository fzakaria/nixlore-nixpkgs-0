From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakounePlugins.quickscope-kak: use Lua 5.5
Date: Tue, 06 Oct 2026 18:51:14 +0000
Message-ID: <570976.patch.e99035fe7d8b@nixpkgs.nixlore.dev>
In-Reply-To: <570976@nixpkgs.nixlore.dev>
References: <570976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570976/commits/e99035fe7d8b10a2d2283a5e73e14a6b67f76e96
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override tried to pin the interpreter by rewriting the `|lua` call in
quickscope.kak from its own installPhase. buildKakounePlugin always
replaces installPhase with its generic copy step, so that rewrite has
not run since the helper was introduced. The installed plugin called
whatever `lua` was on PATH, and the package carried no runtime
reference to lua5_3; without a `lua` on PATH, quickscope drew no highlights and logged an
error only in the editor's *debug* buffer.

Move the rewrite to postInstall, which the builder runs, and point it
at Lua 5.5. --replace-fail turns a future upstream change to the call
into a build failure instead of another silent no-op.

quickscope.lua only needs the utf8 library (Lua 5.3+). It reassigns
the second generic-for variables (line, word) but never the control
variable, so Lua 5.5's read-only loop control variables do not affect
it. Upstream does not state a supported Lua version:
https://git.sr.ht/~voroskoi/quickscope.kak/tree/v1.0.0/item/quickscope.lua#L54
https://git.sr.ht/~voroskoi/quickscope.kak/tree/v1.0.0/item/quickscope.lua#L71
https://git.sr.ht/~voroskoi/quickscope.kak/tree/v1.0.0/item/quickscope.kak#L44

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude (Opus 5.5)
Assisted-by: Codex (GPT-6.1-sol)
---
 .../editors/kakoune/plugins/overrides.nix            | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
index 71537c1f51ac..8b733b98750a 100644
--- a/pkgs/applications/editors/kakoune/plugins/overrides.nix
+++ b/pkgs/applications/editors/kakoune/plugins/overrides.nix
@@ -12,7 +12,7 @@
   git,
   guile,
   kakoune-unwrapped,
-  lua5_3,
+  lua5_5,
   plan9port,
   rustPlatform,
 }:
@@ -198,13 +198,9 @@ self: super: {
       sha256 = "0y1g3zpa2ql8l9rl5i2w84bka8a09kig9nq9zdchaff5pw660mcx";
     };
 
-    buildInputs = [ lua5_3 ];
-
-    installPhase = ''
-      mkdir -p $out/share/kak/autoload/plugins/
-      cp quickscope.* $out/share/kak/autoload/plugins/
-      # substituteInPlace does not like the pipe
-      sed -e 's,[|] *lua,|${lua5_3}/bin/lua,' quickscope.kak >$out/share/kak/autoload/plugins/quickscope.kak
+    postInstall = ''
+      substituteInPlace $out/share/kak/autoload/plugins/quickscope-kak/quickscope.kak \
+        --replace-fail '|lua ' '|${lib.getExe lua5_5} '
     '';
 
     meta = {
