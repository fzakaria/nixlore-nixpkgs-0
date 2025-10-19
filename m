From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boringssl: exclude character conversion warning under clang
Date: Sun, 19 Oct 2025 22:23:55 +0000
Message-ID: <453630.patch.1581bbc35efe@nixpkgs.nixlore.dev>
In-Reply-To: <453630@nixpkgs.nixlore.dev>
References: <453630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453630/commits/1581bbc35efe8b3f2c9095a6f630fa7df30830d2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boringssl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 92cb25cba6aa..40bd420a157d 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -47,6 +47,9 @@ buildGoModule (finalAttrs: {
       # Needed with GCC 12 but breaks on darwin (with clang)
       "-Wno-error=stringop-overflow"
     ]
+    ++ lib.optionals stdenv.cc.isClang [
+      "-Wno-error=character-conversion"
+    ]
   );
 
   buildPhase = ''
