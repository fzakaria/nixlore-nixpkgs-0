From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkgnutella: fix build with gcc 15
Date: Wed, 20 May 2026 15:19:14 +0000
Message-ID: <522274.patch.d0122900dc6f@nixpkgs.nixlore.dev>
In-Reply-To: <522274@nixpkgs.nixlore.dev>
References: <522274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522274/commits/d0122900dc6f6029b60138623b73a7a78e1581ed
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkgnutella/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gtkgnutella/package.nix b/pkgs/by-name/gt/gtkgnutella/package.nix
index eb22ca254827..f355e0f8165b 100644
--- a/pkgs/by-name/gt/gtkgnutella/package.nix
+++ b/pkgs/by-name/gt/gtkgnutella/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     gtk2
   ];
 
+  # `typedef int bool;` in src/types.h collides with C23's bool keyword.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   configureScript = "./build.sh";
   configureFlags = [
     "--configure-only"
