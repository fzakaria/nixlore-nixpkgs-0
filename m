From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uucp: fix build with clang
Date: Mon, 09 Nov 2026 16:51:00 +0000
Message-ID: <585572.patch.fcc229d4005a@nixpkgs.nixlore.dev>
In-Reply-To: <585572@nixpkgs.nixlore.dev>
References: <585572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585572/commits/fcc229d4005af4d68cbeca76ed02c1c5012acd55
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uucp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/uu/uucp/package.nix b/pkgs/by-name/uu/uucp/package.nix
index 4a988fdb5652..a5635a562e3e 100644
--- a/pkgs/by-name/uu/uucp/package.nix
+++ b/pkgs/by-name/uu/uucp/package.nix
@@ -51,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
   # contains snippets like `main(){return(0);}` that modern compilers dislike.
   nativeBuildInputs = [ autoreconfHook ];
 
+  # clang rejects old-style function definitions in C23
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   makeFlags = [ "AR:=$(AR)" ];
 
   passthru.tests.version = testers.testVersion {
