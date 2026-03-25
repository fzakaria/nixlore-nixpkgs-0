From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] radicle-node: link radicle-ci-broker test
Date: Wed, 25 Mar 2026 20:07:49 +0000
Message-ID: <503493.patch.5f8673c5c40d@nixpkgs.nixlore.dev>
In-Reply-To: <503493@nixpkgs.nixlore.dev>
References: <503493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503493/commits/5f8673c5c40da1c4d58a9f543fe1ed84e17cca10
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b42b706a57e7b47f33dcfd0bbc46aaebca0e5462)
---
 pkgs/by-name/ra/radicle-node/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 31d4de973a4f..873a6b79d720 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -144,6 +144,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
           services.radicle.package = finalAttrs.finalPackage;
         };
       };
+      ci-broker = nixosTests.radicle-ci-broker.extendNixOS {
+        module = {
+          services.radicle.package = finalAttrs.finalPackage;
+        };
+      };
     };
   };
 
