From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/42] magika-cli: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:24 +0000
Message-ID: <581583.patch.ec34e0fa8823@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/ec34e0fa8823cdef3c9431b01332bf2cf597cf71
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
