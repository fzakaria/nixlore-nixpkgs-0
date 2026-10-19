From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixosTests.php: remove"
Date: Mon, 19 Oct 2026 17:08:00 +0000
Message-ID: <576048.patch.bd6a60b552ca@nixpkgs.nixlore.dev>
In-Reply-To: <576048@nixpkgs.nixlore.dev>
References: <576048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576048/commits/bd6a60b552cad6ea7517e2464bc12e449c417a45
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 477538c03addbfcd76938b12cbf81d53bd1b8a84.

We want to have the default PHP pass as channel blocker.
---
 nixos/tests/all-tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f8b9aaea2e9c..5ea9e2a0665a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1496,6 +1496,10 @@ in
   phosh = runTest ./phosh.nix;
   photonvision = runTest ./photonvision.nix;
   photoprism = runTest ./photoprism.nix;
+  php = import ./php/default.nix {
+    inherit runTest;
+    php = pkgs.php;
+  };
   php82 = import ./php/default.nix {
     inherit runTest;
     php = pkgs.php82;
