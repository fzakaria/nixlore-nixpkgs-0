From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.hook: allow for global build flag overrides
Date: Sun, 21 Sep 2025 14:56:04 +0000
Message-ID: <444988.patch.2f7e7091a8a6@nixpkgs.nixlore.dev>
In-Reply-To: <444988@nixpkgs.nixlore.dev>
References: <444988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444988/commits/2f7e7091a8a63cd306c8252cc12ac3c6c009949a
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/hook.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
index b199728eb7bd..2620414b6a2e 100644
--- a/pkgs/development/compilers/zig/hook.nix
+++ b/pkgs/development/compilers/zig/hook.nix
@@ -4,6 +4,7 @@
   zig,
   stdenv,
   xcbuild,
+  globalBuildFlags ? [ "-Dcpu=baseline" ],
 }:
 
 makeSetupHook {
@@ -47,10 +48,7 @@ makeSetupHook {
           else
             "-Drelease-safe=true";
       in
-      [
-        "-Dcpu=baseline"
-        releaseType
-      ];
+      globalBuildFlags ++ [ releaseType ];
   };
 
   passthru = { inherit zig; };
