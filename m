From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agnos: 0.1.1 -> 0.1.1-unstable-2026-11-06
Date: Mon, 09 Nov 2026 18:40:42 +0000
Message-ID: <585624.patch.b3e8f69d6a85@nixpkgs.nixlore.dev>
In-Reply-To: <585624@nixpkgs.nixlore.dev>
References: <585624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585624/commits/b3e8f69d6a8522193381c57d5eba59e0ebd35d3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes https://github.com/krtab/agnos/pull/100, which sets a
User-Agent on ACME requests as required by RFC 8555. pebble >= 2.10.0
rejects requests without one, which would break nixosTests.agnos.

Also picks up upstream dependency bumps (openssl, time, bytes, rand)
made since v0.1.1. Switch to unstableGitUpdater until a new release
is tagged.

(cherry picked from commit 07ed013cfff4f9ffd2027b527362dd9a8259a02c)
---
 pkgs/by-name/ag/agnos/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ag/agnos/package.nix b/pkgs/by-name/ag/agnos/package.nix
index e51833bdde9a..044f7728051d 100644
--- a/pkgs/by-name/ag/agnos/package.nix
+++ b/pkgs/by-name/ag/agnos/package.nix
@@ -5,19 +5,20 @@
   rustPlatform,
   openssl,
   pkg-config,
+  unstableGitUpdater,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agnos";
-  version = "0.1.1";
+  version = "0.1.1-unstable-2026-11-06";
 
   src = fetchFromGitHub {
     owner = "krtab";
     repo = "agnos";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-wHzKHduxqG7PBsGK39lCRyzhf47mdjCXhn3W1pOXQO0=";
+    rev = "6bcbc16cd5be18e8c80b86a77bbf8840795774c1";
+    hash = "sha256-hHy+jfZzQGV56fWNQAfqtwUI6ina8mW/u6Ln6Wm//iY=";
   };
 
-  cargoHash = "sha256-iRHJ8xmF9CzuVDkBVHD1LGv/YQS5V+oV05+7Pe04ckM=";
+  cargoHash = "sha256-yGeE36oeCF2TxVQt+2xU1Kb9ux4yMiGFJdeiRbYN6kI=";
 
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
@@ -29,5 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ justinas ];
   };
 
-  passthru.tests = nixosTests.agnos;
+  passthru = {
+    tests = nixosTests.agnos;
+    updateScript = unstableGitUpdater { tagPrefix = "v"; };
+  };
 })
