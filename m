From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] higan: run icarus from its store path
Date: Tue, 01 Dec 2026 10:03:13 +0000
Message-ID: <596039.patch.f3cf02ce2215@nixpkgs.nixlore.dev>
In-Reply-To: <596039@nixpkgs.nixlore.dev>
References: <596039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596039/commits/f3cf02ce2215d4b253359b6e26d916d26615b165
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/hi/higan/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hi/higan/package.nix b/pkgs/by-name/hi/higan/package.nix
index f516c24615f2..3fbbaf2b6266 100644
--- a/pkgs/by-name/hi/higan/package.nix
+++ b/pkgs/by-name/hi/higan/package.nix
@@ -73,6 +73,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/0003-hiro-cocoa-draw-in-bounds.patch
   ];
 
+  # higan runs icarus from PATH to import and identify games, which fails
+  # when it's started from a desktop launcher or the macOS Dock
+  postPatch = ''
+    substituteInPlace higan-ui/panel-items/port-connector.cpp higan-ui/emulator/platform.cpp \
+      --replace-fail 'execute("icarus"' 'execute("${placeholder "out"}/bin/icarus"'
+  '';
+
   # nall/traits.hpp specializes std::is_signed for int128_t, which clang rejects by default
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-invalid-specialization";
 
