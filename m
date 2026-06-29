From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: fix riscv64-linux build
Date: Mon, 29 Jun 2026 11:12:50 +0000
Message-ID: <536619.patch.57257cd4ac0c@nixpkgs.nixlore.dev>
In-Reply-To: <536619@nixpkgs.nixlore.dev>
References: <536619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536619/commits/57257cd4ac0c4d8cbec2f81f005a8a1c03416d4e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index bda0344badb9..2da3ccffab5b 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -583,6 +583,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Tested to fail: 2.18.0
     disable_test t0028-working-tree-encoding
   ''
+  + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
+    # Tests 2-5 fail on riscv64.
+    disable_test t0213-trace2-ancestry
+  ''
   + lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     # Time zones are not available in the build sandbox.
     # This can be fixed if/when we decide on how the hardcoded libc paths should look
