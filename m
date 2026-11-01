From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php: add missing phase hooks
Date: Sun, 01 Nov 2026 21:25:50 +0000
Message-ID: <581941.patch.a59065f24bd2@nixpkgs.nixlore.dev>
In-Reply-To: <581941@nixpkgs.nixlore.dev>
References: <581941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581941/commits/a59065f24bd246c85245925f63c6cd64fd98340f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/build-pecl.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
index c94bc156334d..85c61e903b7d 100644
--- a/pkgs/build-support/php/build-pecl.nix
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -59,10 +59,17 @@ stdenv.mkDerivation (
         dep: "mkdir -p ext; ln -s ${dep.dev}/include ext/${dep.extensionName}"
       ) internalDeps}
     '';
-    checkPhase = "NO_INTERACTON=yes make test";
+
+    checkPhase = ''
+      runHook preCheck
+
+      NO_INTERACTON=yes make test
+
+      runHook postCheck
+    '';
 
     passthru = passthru // {
-      # Thes flags were introduced for `nix-update` so that it can update
+      # These flags were introduced for `nix-update` so that it can update
       # PHP extensions correctly.
       # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
       isPhpExtension = true;
