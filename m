From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inko: dylib fix
Date: Mon, 04 May 2026 23:14:53 +0000
Message-ID: <516674.patch.00c661b83500@nixpkgs.nixlore.dev>
In-Reply-To: <516674@nixpkgs.nixlore.dev>
References: <516674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516674/commits/00c661b83500991b5778adde04465751bc0ded2a
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inko/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
index edcfe47691ab..601884999cc9 100644
--- a/pkgs/by-name/in/inko/package.nix
+++ b/pkgs/by-name/in/inko/package.nix
@@ -47,6 +47,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/inko \
       --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ${stdenv.cc.targetPrefix}install_name_tool \
+      -change /libz.1.dylib "${lib.getLib libz}/lib/libz.1.dylib" \
+      "$out/bin/.inko-wrapped"
   '';
 
   postInstall = ''
