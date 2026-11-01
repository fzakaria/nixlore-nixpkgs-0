From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php: add `--show-diff` to `make test`
Date: Sun, 01 Nov 2026 21:25:51 +0000
Message-ID: <581941.patch.1bd9ffc55d41@nixpkgs.nixlore.dev>
In-Reply-To: <581941@nixpkgs.nixlore.dev>
References: <581941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581941/commits/1bd9ffc55d41b00237ad840c6663d14f54f4d889
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful when reporting an issue upstream.
---
 pkgs/build-support/php/build-pecl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
index 85c61e903b7d..808adcd65129 100644
--- a/pkgs/build-support/php/build-pecl.nix
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (
     checkPhase = ''
       runHook preCheck
 
-      NO_INTERACTON=yes make test
+      NO_INTERACTON=yes make test TESTS="--show-diff"
 
       runHook postCheck
     '';
