From: "r33drichards" <57335981+r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules: provide missing test system dependencies
Date: Sat, 14 Nov 2026 04:27:00 +0000
Message-ID: <587959.patch.047423cbe3b3@nixpkgs.nixlore.dev>
In-Reply-To: <587959@nixpkgs.nixlore.dev>
References: <587959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587959/commits/047423cbe3b35b2de7308047c39adba581cf10ba
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the primary libraries and 40ants ASDF system class needed by package-inferred test systems. Build hamcrest integrations from the writable source tree. Provide cffi-uffi-compat when loading clsql-cffi.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/lisp-modules/ql.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 1b29065a45e2..969d4bd6ff5d 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -233,6 +233,30 @@ let
       cl-readline = super.cl-readline.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.readline ];
       });
+      hamcrest-tests = super.hamcrest-tests.overrideLispAttrs (o: {
+        preBuild = (o.preBuild or "") + ''
+          export CL_SOURCE_REGISTRY="$(pwd)//:$CL_SOURCE_REGISTRY"
+        '';
+        lispLibs = o.lispLibs ++ [
+          self._40ants-asdf-system
+          self.hamcrest
+        ];
+      });
+      cl-telegram-bot-tests = super.cl-telegram-bot-tests.overrideLispAttrs (o: {
+        lispLibs = o.lispLibs ++ [
+          self._40ants-asdf-system
+          self.cl-telegram-bot
+        ];
+      });
+      reblocks-file-server-tests = super.reblocks-file-server-tests.overrideLispAttrs (o: {
+        lispLibs = o.lispLibs ++ [
+          self._40ants-asdf-system
+          self.reblocks-file-server
+        ];
+      });
+      clsql-cffi = super.clsql-cffi.overrideLispAttrs (o: {
+        lispLibs = o.lispLibs ++ [ self.cffi-uffi-compat ];
+      });
       md5 = super.md5.overrideLispAttrs (o: {
         lispLibs = [ super.flexi-streams ];
       });
