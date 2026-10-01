From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xml-security-c: fix build with gcc 16
Date: Thu, 01 Oct 2026 09:32:23 +0000
Message-ID: <568963.patch.07b90f9ec1c9@nixpkgs.nixlore.dev>
In-Reply-To: <568963@nixpkgs.nixlore.dev>
References: <568963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568963/commits/07b90f9ec1c999aebb99771f6877adb92dace4e6
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs now defaults to gcc16, which defaults to gnu++20 standard.

Upstream needs to be patched, but in the meantime we can just use an older
standard.
---
 pkgs/by-name/xm/xml-security-c/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xm/xml-security-c/package.nix b/pkgs/by-name/xm/xml-security-c/package.nix
index 74be5b66d8aa..e2c30a920d5c 100644
--- a/pkgs/by-name/xm/xml-security-c/package.nix
+++ b/pkgs/by-name/xm/xml-security-c/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-xalan"
   ];
 
+  env.CXXFLAGS = "-std=gnu++17";
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
