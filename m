From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ds4u: fix build
Date: Wed, 21 Oct 2026 16:08:26 +0000
Message-ID: <576902.patch.5f1929ce4f76@nixpkgs.nixlore.dev>
In-Reply-To: <576902@nixpkgs.nixlore.dev>
References: <576902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576902/commits/5f1929ce4f768d1357e958526642ecda397f935e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelfHook can no longer resolve libgcc_s.so.1 for the Rust binary
since the 2026-10-16 staging-next merge, failing the build. Add the GCC
runtime library to buildInputs so it is found.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ds/ds4u/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ds/ds4u/package.nix b/pkgs/by-name/ds/ds4u/package.nix
index 2396f5a873fc..62d998e51f25 100644
--- a/pkgs/by-name/ds/ds4u/package.nix
+++ b/pkgs/by-name/ds/ds4u/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitea,
   rustPlatform,
   pkg-config,
@@ -52,6 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     systemd
     hidapi
+    # libgcc_s.so.1
+    (lib.getLib stdenv.cc.cc)
   ];
 
   # autoPatchelfHook doesnt find these automatically using dlopen
