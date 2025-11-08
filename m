From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] servo: mark broken on darwin
Date: Sat, 08 Nov 2025 11:03:07 +0000
Message-ID: <459712.patch.f5f8aab96489@nixpkgs.nixlore.dev>
In-Reply-To: <459712@nixpkgs.nixlore.dev>
References: <459712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459712/commits/f5f8aab9648946d152652b19bdf52222f97ba8ef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  = note: Undefined symbols for architecture arm64:
            "typeinfo for js::BaseProxyHandler", referenced from:
                typeinfo for ForwardingProxyHandler in libmozjs_sys-aaa8b4d8213d86fd.rlib(702045c0c9daef17-jsglue.o)
            "typeinfo for js::Wrapper", referenced from:
                typeinfo for WrapperProxyHandler in libmozjs_sys-aaa8b4d8213d86fd.rlib(702045c0c9daef17-jsglue.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)
---
 pkgs/by-name/se/servo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 1a17596d64f5..6ec0104350f5 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -180,6 +180,8 @@ rustPlatform.buildRustPackage {
   };
 
   meta = {
+    # undefined libmozjs_sys symbols during linking
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Embeddable, independent, memory-safe, modular, parallel web rendering engine";
     homepage = "https://servo.org";
     license = lib.licenses.mpl20;
