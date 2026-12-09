From: "Hubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zzt-rust: add bindgenHook for Darwin builds
Date: Wed, 09 Dec 2026 23:37:59 +0000
Message-ID: <600096.patch.6b99a8bd8fef@nixpkgs.nixlore.dev>
In-Reply-To: <600096@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096/commits/6b99a8bd8fef64950639210ad48fd0b30c87d798
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Google Gemini 4 Neon)
---
 pkgs/by-name/zz/zzt-rust/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
index 64c46dccd993..e5d2ad3bcbb7 100644
--- a/pkgs/by-name/zz/zzt-rust/package.nix
+++ b/pkgs/by-name/zz/zzt-rust/package.nix
@@ -34,16 +34,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    udev
-  ];
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      udev
+    ]
+    # bindgenHook supplies libclang for coreaudio-sys' bindgen on Darwin.
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
 
   postInstall = ''
     mkdir -p "$out/share/zzt-rust"
     install -m644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
     install -m644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
-    install -m644 reference/reconstruction-of-zzt/DOC/*.HLP -t "$out/share/zzt-rust/"
+    install -m644 reference/reconstruction-of-zzt/DOC/*.HLP "$out/share/zzt-rust/"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace packaging/linux/io.github.duhubz.zzt-rust.desktop \
