From: "yilisharcs" <yilisharcs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5_5: add readline support on linux
Date: Fri, 12 Jun 2026 02:53:40 +0000
Message-ID: <530910.patch.e201345dc45e@nixpkgs.nixlore.dev>
In-Reply-To: <530910@nixpkgs.nixlore.dev>
References: <530910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530910/commits/e201345dc45ea7ba3a59dd528347016e58f7cd57
X-GitHub-Login: yilisharcs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.5 uses dlopen for readline, not DT_NEEDED. add it back in postFixup

Assisted-by: opencode <google/gemini-3-flash-preview>
---
 pkgs/development/interpreters/lua-5/interpreter.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index c4fc149074ee..00d59151f59e 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -188,6 +188,10 @@ stdenv.mkDerivation (
       mv $out/share/doc/lua $out/share/doc/lua-${finalAttrs.version}
     '';
 
+    postFixup = lib.optionalString (stdenv.hostPlatform.isLinux && luaversion == "5.5" && !staticOnly) ''
+      patchelf --add-rpath "${readline}/lib" "$out/bin/lua"
+    '';
+
     # copied from python
     passthru =
       let
