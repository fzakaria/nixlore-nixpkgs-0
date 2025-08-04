From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.auto-patchelf-hook: limit to x86_64-linux
Date: Mon, 04 Aug 2025 09:04:13 +0000
Message-ID: <430864.patch.e6821ba6f274@nixpkgs.nixlore.dev>
In-Reply-To: <430864@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864/commits/e6821ba6f274338868465075f96c0d741c392e8e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

downloads x86_64-linux only binary
---
 pkgs/test/auto-patchelf-hook/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/test/auto-patchelf-hook/package.nix b/pkgs/test/auto-patchelf-hook/package.nix
index 7f5919a1ea3e..21d99e5d75b8 100644
--- a/pkgs/test/auto-patchelf-hook/package.nix
+++ b/pkgs/test/auto-patchelf-hook/package.nix
@@ -100,4 +100,8 @@ stdenv.mkDerivation {
 
   doInstallCheck = true;
   inherit __structuredAttrs;
+  meta = {
+    # Downloads an x86_64-linux only binary
+    platforms = [ "x86_64-linux" ];
+  };
 }
