From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] magika-cli: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:45 +0000
Message-ID: <581958.patch.92e637b5ef92@nixpkgs.nixlore.dev>
In-Reply-To: <581958@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958/commits/92e637b5ef92dd7298dde7fae96868321cb4c452
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magika-cli/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ma/magika-cli/package.nix b/pkgs/by-name/ma/magika-cli/package.nix
index dc20c6b24b91..9650ace86de9 100644
--- a/pkgs/by-name/ma/magika-cli/package.nix
+++ b/pkgs/by-name/ma/magika-cli/package.nix
@@ -92,9 +92,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "magika";
     platforms = with lib.platforms; unix ++ windows;
-
-    # The package test fails on Darwin with this error, even though the build succeeds:
-    # libc++abi: terminating due to uncaught exception of type std::__1::system_error: mutex lock failed: Invalid argument
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
