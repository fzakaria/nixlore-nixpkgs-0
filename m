From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] rustup: fix forced system deps
Date: Tue, 30 Jun 2026 15:52:38 +0000
Message-ID: <537108.patch.b8bd3616b986@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/b8bd3616b9869c317d6369beb9245fe92aebef21
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rustup/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 837c3aa3d2f6..4380f2c60da8 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -7,6 +7,7 @@
   rustPlatform,
   makeBinaryWrapper,
   pkg-config,
+  aws-lc,
   openssl,
   curl,
   writableTmpDirAsHomeHook,
@@ -44,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     curl
     zlib
