From: "not a cow" <agielow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geode-cli: 3.9.0 -> 4.0.2
Date: Mon, 23 Nov 2026 05:33:49 +0000
Message-ID: <591975.patch.89f5174cdb19@nixpkgs.nixlore.dev>
In-Reply-To: <591975@nixpkgs.nixlore.dev>
References: <591975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591975/commits/89f5174cdb195b440367595df22a30f27b43c8cd
X-GitHub-Login: not-a-cowfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geode-cli/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
index 8d75f79be2af..7fa6f53ec76d 100644
--- a/pkgs/by-name/ge/geode-cli/package.nix
+++ b/pkgs/by-name/ge/geode-cli/package.nix
@@ -7,12 +7,13 @@
   installShellFiles,
   pkg-config,
   openssl,
+  perl,
   libgit2,
   zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "geode-cli";
-  version = "3.9.0";
+  version = "4.0.2";
 
   geode = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/geode${stdenv.hostPlatform.extensions.executable}";
 
@@ -20,14 +21,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "geode-sdk";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mRvN5kp2AtOSQDPWjk3DBhWgMPXzuATjdu+CPGDHY3E=";
+    hash = "sha256-ygfBAIioXoA5IH4vQb5wFNSBA7ODnJiI9/reIQ5tR3M=";
   };
 
-  cargoHash = "sha256-gfJXXRv0jofwjf/pmrIOD7CWQk1b/xecAW8ptTC9K6k=";
+  cargoHash = "sha256-pCyChlSfmI7rXrgVTQ4t0hdmTuxgY4LAQTAv7/56Qlk=";
 
   nativeBuildInputs = [
     pkg-config
     installShellFiles
+    perl
   ];
 
   buildInputs = [
