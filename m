From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeShellApplication: pass down most custom arguments via derivationArgs
Date: Mon, 10 Nov 2025 18:42:43 +0000
Message-ID: <460420.patch.3204ef40923a@nixpkgs.nixlore.dev>
In-Reply-To: <460420@nixpkgs.nixlore.dev>
References: <460420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460420/commits/3204ef40923a38aabc2f013caf3d7897c65a9433
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass most `writeShellApplication`-specific arguments with their default
down stdenvNoCC.mkDerivation via `writeTextFile`'s derivationArgs.

The only exception is `runtimeEnv`,
which can only be passed when enabling structured attributes.
---
 pkgs/build-support/trivial-builders/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 8f7e9cf14841..586ae4ab2398 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -339,8 +339,16 @@ rec {
         name
         meta
         passthru
-        derivationArgs
         ;
+      derivationArgs = derivationArgs // {
+        inherit
+          runtimeInputs
+          excludeShellChecks
+          extraShellCheckFlags
+          bashOptions
+          inheritPath
+          ;
+      };
       executable = true;
       destination = "/bin/${name}";
       allowSubstitutes = true;
